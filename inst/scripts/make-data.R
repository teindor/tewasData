# Build the .rds resources served by tewasData from the tables of the tree maps.
#
# Each resource is converted 1:1 from a table of the tewas project that was
# fixed ("locked") under its sha256 on the date given:
#   treeB_hm450_hg38  <external_dir>/treeB_hm450_hg38.tsv.gz  (2026-09-20)
#   treeB_epic_hg38   <external_dir>/treeB_epic_hg38.tsv.gz   (2026-12-05)
# The script refuses a table whose sha256 is not the recorded one (the registry
# in R/accessors.R), converts positions, domain ends and the consensus flag to
# integers where they are written as plain whole numbers, and
# checks that the data.frame written back as text equals the locked text line
# for line. The project's own record of the decisions behind the EPIC map is
# archived with the .rds files on Zenodo; the vignette gives them in plain words.
#
# Usage, from the package root:
#   Rscript inst/scripts/make-data.R <external_dir> [<out_dir>] [--no-sha-check]
# <out_dir> (default hub_upload) receives the .rds files deposited on Zenodo
# and a MANIFEST.sha256. --no-sha-check is for tests on stand-in tables only;
# the files it writes are marked and must not be deposited.

args <- commandArgs(trailingOnly = TRUE)
nosha <- "--no-sha-check" %in% args
args <- setdiff(args, "--no-sha-check")
stopifnot(
    length(args) >= 1L,
    dir.exists(args[[1]]),
    file.exists("R/accessors.R")
)
ext <- args[[1]]
out_dir <- if (length(args) >= 2L) args[[2]] else "hub_upload"
dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
source("R/accessors.R")
reg <- .TEWAS_DATA_RESOURCES
sha <- function(f) {
    sub(
        " .*$",
        "",
        system(
            sprintf(
                "(shasum -a 256 %s 2>/dev/null || sha256sum %s)",
                shQuote(f),
                shQuote(f)
            ),
            intern = TRUE
        )[1]
    )
}
cols <- c(
    "cpg",
    "chr",
    "pos",
    "tad_id",
    "tad_start",
    "tad_end",
    "tad_consensus",
    "dmr1_unit",
    "dmr1_source"
)
ints <- c("pos", "tad_start", "tad_end", "tad_consensus")
man <- character(0)
for (i in seq_len(nrow(reg))) {
    r <- reg$name[i]
    src <- file.path(ext, paste0(r, ".tsv.gz"))
    if (!file.exists(src)) {
        stop("not there: ", src, call. = FALSE)
    }
    s <- sha(src)
    if (!nosha && !identical(s, reg$source_sha256[i])) {
        stop(
            r,
            ": ",
            src,
            " has sha256 ",
            s,
            ", not the locked ",
            reg$source_sha256[i],
            ". Nothing was written for it.",
            call. = FALSE
        )
    }
    lines <- readLines(gzfile(src))
    x <- utils::read.delim(
        text = lines,
        colClasses = "character",
        quote = "",
        comment.char = "",
        na.strings = character(0),
        check.names = FALSE,
        stringsAsFactors = FALSE
    )
    stopifnot(identical(names(x), cols))
    for (k in ints) {
        v <- suppressWarnings(as.integer(x[[k]]))
        if (!anyNA(v) && identical(as.character(v), x[[k]])) {
            x[[k]] <- v
        } else if (k == "pos") {
            stop(
                r,
                ": column pos is not a whole number written plainly.",
                call. = FALSE
            )
        } else {
            cat(
                "!! ",
                r,
                ": column ",
                k,
                " is not a whole number written plainly",
                " (for example '",
                x[[k]][which(is.na(v) | as.character(v) != x[[k]])[1]],
                "'); it is kept as text, exactly as locked\n",
                sep = ""
            )
        }
    }
    back <- do.call(paste, c(lapply(x, as.character), sep = "\t"))
    if (!identical(back, lines[-1])) {
        stop(
            r,
            ": the data.frame written back as text is not the locked text.",
            call. = FALSE
        )
    }
    if (!nosha && nrow(x) != reg$rows[i]) {
        stop(
            r,
            ": ",
            nrow(x),
            " rows, the registry says ",
            reg$rows[i],
            call. = FALSE
        )
    }
    attr(x, "resource") <- r
    attr(x, "source_sha256") <- s
    attr(x, "text_sha256") <- if (nosha) NA_character_ else reg$text_sha256[i]
    attr(x, "sha_checked") <- !nosha
    f <- file.path(out_dir, paste0(r, ".rds"))
    saveRDS(x, f, version = 3)
    y <- readRDS(f)
    stopifnot(identical(x, y))
    man <- c(man, paste0(sha(f), "  ", basename(f)))
    cat(sprintf(
        "%-18s %7d rows | units %6d | source sha256 %s (%s) | %s %.1f MB sha256 %s\n",
        r,
        nrow(x),
        length(unique(x$dmr1_unit[nzchar(x$dmr1_unit)])),
        s,
        if (nosha) {
            "NOT CHECKED: stand-in, do not deposit"
        } else {
            "the locked table"
        },
        f,
        file.size(f) / 2^20,
        sha(f)
    ))
}
writeLines(man, file.path(out_dir, "MANIFEST.sha256"))
a <- readRDS(file.path(out_dir, "treeB_hm450_hg38.rds"))
b <- readRDS(file.path(out_dir, "treeB_epic_hg38.rds"))
m <- match(a$cpg, b$cpg)
same <- !anyNA(m) &&
    all(vapply(cols, function(k) identical(a[[k]], b[[k]][m]), TRUE))
cat("the 450K map is inside the EPIC map unchanged:", same, "\n")
if (!same) {
    stop("the EPIC map does not hold the 450K map unchanged.", call. = FALSE)
}
cat("wrote ", out_dir, "/MANIFEST.sha256\n", sep = "")
