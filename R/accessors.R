# Accessors for the tewas tree maps served from ExperimentHub.
#
# Two retrieval modes, as in cpgdirectionData:
#   - ExperimentHub (default): the resource is fetched from the Hub on first
#     use and cached by ExperimentHub.
#   - local directory: options(tewasData.local = "<dir>") reads
#     "<dir>/<name>.rds" instead. For air-gapped machines, CI, and for
#     testing the full stack before the Hub upload exists.

# the resource registry: `name` is the stable identifier used by tewasData();
# `title` is the ExperimentHub title (it embeds the name). `source_sha256`
# is the sha256 of the gzip table the resource was converted from
# (gzip -n), `text_sha256` of its text, and `rows` its number of probes.
.TEWAS_DATA_RESOURCES <- data.frame(
    name = c(
        "treeB_hm450_hg38",
        "treeB_epic_hg38"
    ),
    title = c(
        "tewas treeB_hm450_hg38",
        "tewas treeB_epic_hg38"
    ),
    description = c(
        paste(
            "Tree map of the tewas package for the Illumina 450K array (hg38):",
            "449,659 probes, each in one of 2,923 topologically associating",
            "domains of GM12878 (Rao et al. 2014; 3D Genome Browser call set)",
            "with a flag for domains seen in other blood-lineage cells.",
            "160,231 probes are in one of 53,527 regions of co-methylated",
            "probes from blood catalogs: CoMeBack (87,265 probes), then Jajoo",
            "et al. (72,966 probes). Probes outside every domain are not in",
            "the table. Columns: cpg, chr, pos, tad_id, tad_start, tad_end,",
            "tad_consensus, dmr1_unit, dmr1_source"
        ),
        paste(
            "Tree map of the tewas package for the Illumina EPIC arrays (hg38):",
            "956,030 probes. The 449,659 rows of treeB_hm450_hg38 are in it",
            "unchanged; 506,371 probes that are on EPIC v2 and not on the 450K",
            "are placed in the same domains by position. Of these, 26,459 are",
            "in 11,785 further regions of the CoMeBack catalog, and 21,608",
            "join the region of a 450K probe that the Jajoo et al. blood",
            "catalog groups them with and that lies within 500 bp; 458,304 are",
            "in no cataloged region. Same columns as treeB_hm450_hg38"
        )
    ),
    genome = c("hg38", "hg38"),
    rows = c(449659L, 956030L),
    source_sha256 = c(
        "dc93cab7e410419dbd6c6da2d23808bd4d1c4c78de4683997b1b4b779ea1b68d",
        "7ceca73124ef6b68745a45f2a0928190364caa4676733ed44c46833bc19becdf"
    ),
    text_sha256 = c(
        "3dca633516a5e302b11613e67b6003bd92030cf31edf5d3e754649f0a6b3de65",
        "0f48161d195e6e58fcea09047ac4add133c963acac0b15ebfc2468c6ff455adb"
    ),
    stringsAsFactors = FALSE
)


#' The tree maps this package serves
#'
#' @return A \code{data.frame} with one row per resource: \code{name} (the
#'   identifier accepted by \code{\link{tewasData}}), \code{title} (the
#'   ExperimentHub title), \code{description}, \code{genome}, \code{rows}
#'   (probes), and the sha256 of the table the resource was converted
#'   from (\code{source_sha256} of the gzip file, \code{text_sha256} of its
#'   text).
#' @examples
#' tewasData_resources()[, c("name", "genome", "rows")]
#' @export
tewasData_resources <- function() {
    .TEWAS_DATA_RESOURCES
}


#' Retrieve one tewas tree map
#'
#' Fetches the named resource from ExperimentHub (cached locally by the Hub
#' after the first download), or from a local directory when
#' \code{options(tewasData.local = "<dir>")} is set -- the directory must
#' hold the resource as \code{"<name>.rds"}. The local mode serves
#' air-gapped machines and lets tewas run against a pinned snapshot.
#'
#' @param name One of \code{tewasData_resources()$name}.
#' @return A \code{data.frame} with one row per probe and the columns
#'   \code{cpg}, \code{chr}, \code{pos}, \code{tad_id}, \code{tad_start},
#'   \code{tad_end}, \code{tad_consensus}, \code{dmr1_unit} and
#'   \code{dmr1_source}. An empty \code{dmr1_unit} means that the probe is
#'   in no cataloged region. The attributes \code{source_sha256} and
#'   \code{text_sha256} identify the table it was converted from.
#' @examples
#' # The default retrieval is ExperimentHub (cached after first use):
#' #   tree <- tewasData("treeB_epic_hg38")
#' # The local mode serves the same files from a directory, demonstrated
#' # here with a stand-in so the example runs without network access:
#' d <- tempfile(); dir.create(d)
#' saveRDS(data.frame(cpg = "cg00000029", chr = "chr16", pos = 53434200L),
#'         file.path(d, "treeB_hm450_hg38.rds"))
#' old <- options(tewasData.local = d)
#' tree <- tewasData("treeB_hm450_hg38")
#' head(tree)
#' options(old)
#' @export
tewasData <- function(name) {
    stopifnot(is.character(name), length(name) == 1L)
    reg <- .TEWAS_DATA_RESOURCES
    if (!name %in% reg$name) {
        stop(
            "Unknown resource '",
            name,
            "'. Available: ",
            paste(reg$name, collapse = ", "),
            call. = FALSE
        )
    }
    localdir <- getOption("tewasData.local", Sys.getenv("TEWASDATA_LOCAL", ""))
    if (!is.null(localdir) && length(localdir) == 1L && nzchar(localdir)) {
        f <- file.path(localdir, paste0(name, ".rds"))
        if (!file.exists(f)) {
            stop(
                "options(tewasData.local=) is set, but '",
                f,
                "' does not exist.",
                call. = FALSE
            )
        }
        return(readRDS(f))
    }
    eh <- ExperimentHub::ExperimentHub()
    hub <- AnnotationHub::query(eh, "tewasData")
    title <- reg$title[match(name, reg$name)]
    ids <- names(hub)[hub$title == title]
    if (!length(ids)) {
        stop(
            "Resource '",
            name,
            "' is not listed on ExperimentHub for this ",
            "Bioconductor version (the Hub was reached and ",
            length(hub),
            " tewasData resource(s) are listed). For an offline copy, point ",
            "options(tewasData.local=) at a directory holding the .rds files.",
            call. = FALSE
        )
    }
    # several versions of a resource can coexist on the Hub; take the newest
    eh[[ids[length(ids)]]]
}


#' @rdname tree-accessors
#' @name tree-accessors
#' @title Named accessors for the tree maps
#' @description Convenience wrappers around \code{\link{tewasData}}:
#'   \code{getTreeBHm450()} returns the map for the 450K array and
#'   \code{getTreeBEpic()} the map for the EPIC arrays, which holds the 450K
#'   map unchanged.
#' @return A \code{data.frame}; see \code{\link{tewasData}}.
#' @examples
#' # Hub retrieval (default):  tree <- getTreeBEpic()
#' # Local-mode stand-in so the example runs without network access:
#' d <- tempfile(); dir.create(d)
#' saveRDS(data.frame(cpg = "cg00000029", chr = "chr16", pos = 53434200L),
#'         file.path(d, "treeB_epic_hg38.rds"))
#' old <- options(tewasData.local = d)
#' head(getTreeBEpic())
#' options(old)
NULL

#' @rdname tree-accessors
#' @export
getTreeBHm450 <- function() tewasData("treeB_hm450_hg38")

#' @rdname tree-accessors
#' @export
getTreeBEpic <- function() tewasData("treeB_epic_hg38")
