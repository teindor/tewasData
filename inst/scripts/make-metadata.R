# Regenerates inst/extdata/metadata.csv from the resource registry in
# R/accessors.R, so the two can never drift apart. Run from the package root
# once the .rds files are on Zenodo:
#   Rscript inst/scripts/make-metadata.R <zenodo record id> <deposit version> <concept DOI>
# for example
#   Rscript inst/scripts/make-metadata.R 12345678 0.99.0 10.5281/zenodo.12345677
# The record id is the Zenodo version that holds the .rds files; the concept
# DOI is the one that always resolves to the latest version.
args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 3L) {
    stop(
        "give the Zenodo record id, the deposit version and the concept DOI",
        call. = FALSE
    )
}
record <- args[[1]]
deposit <- args[[2]]
doi <- args[[3]]
stopifnot(
    grepl("^[1-9][0-9]*$", record),
    nzchar(deposit),
    grepl("^10\\.[0-9]+/", doi)
)
source("R/accessors.R")
reg <- .TEWAS_DATA_RESOURCES
meta <- data.frame(
    Title = reg$title,
    Description = reg$description,
    BiocVersion = "3.25",
    Genome = reg$genome,
    SourceType = "TSV",
    SourceUrl = paste0("https://doi.org/", doi),
    SourceVersion = deposit,
    Species = "Homo sapiens",
    TaxonomyId = 9606L,
    Coordinate_1_based = TRUE,
    DataProvider = "Ein-Dor lab, Reichman University (tewas project)",
    Maintainer = "Tsachi Ein-Dor <teindor@runi.ac.il>",
    RDataClass = "data.frame",
    DispatchClass = "Rds",
    Location_Prefix = "https://zenodo.org/",
    RDataPath = paste0("records/", record, "/files/", reg$name, ".rds"),
    stringsAsFactors = FALSE
)
dir.create("inst/extdata", recursive = TRUE, showWarnings = FALSE)
write.csv(meta, "inst/extdata/metadata.csv", row.names = FALSE)
cat(
    "wrote inst/extdata/metadata.csv (",
    nrow(meta),
    " resources at record ",
    record,
    ", deposit ",
    deposit,
    ", ",
    doi,
    ")\n",
    sep = ""
)
