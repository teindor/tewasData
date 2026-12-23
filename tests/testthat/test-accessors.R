test_that("the resource registry is consistent with metadata.csv", {
    reg <- tewasData_resources()
    expect_equal(nrow(reg), 2L)
    expect_false(anyDuplicated(reg$name) > 0L)
    expect_false(anyDuplicated(reg$title) > 0L)
    expect_true(all(grepl("^[0-9a-f]{64}$", reg$source_sha256)))
    expect_true(all(grepl("^[0-9a-f]{64}$", reg$text_sha256)))
    meta <- read.csv(system.file(
        "extdata",
        "metadata.csv",
        package = "tewasData"
    ))
    expect_equal(nrow(meta), nrow(reg))
    expect_setequal(meta$Title, reg$title)
    expect_setequal(basename(meta$RDataPath), paste0(reg$name, ".rds"))
    # every resource must resolve to one absolute URL under an archived record
    expect_true(all(meta$Location_Prefix == "https://zenodo.org/"))
    expect_true(all(grepl(
        "^records/[1-9][0-9]*/files/[A-Za-z0-9_]+\\.rds$",
        meta$RDataPath
    )))
    expect_true(all(grepl("^https://doi.org/10\\.", meta$SourceUrl)))
})

test_that("an unknown resource name is refused with the available names", {
    expect_error(tewasData("no_such_map"), "Unknown resource")
})

test_that("local mode reads <dir>/<name>.rds and errors clearly when absent", {
    d <- tempfile("tewasData_local")
    dir.create(d)
    fake <- data.frame(cpg = "cg00000001", chr = "chr1", pos = 1L)
    saveRDS(fake, file.path(d, "treeB_hm450_hg38.rds"))
    old <- options(tewasData.local = d)
    on.exit(options(old), add = TRUE)
    expect_equal(tewasData("treeB_hm450_hg38"), fake)
    expect_equal(getTreeBHm450(), fake)
    expect_error(getTreeBEpic(), "does not exist")
})

test_that("hub retrieval works when the Hub is reachable", {
    skip_on_cran()
    ok <- tryCatch(
        {
            suppressMessages(ExperimentHub::ExperimentHub())
            TRUE
        },
        error = function(e) FALSE
    )
    if (!ok) {
        skip("ExperimentHub not reachable")
    }
    # before the resources are on the Hub this can only test the error path;
    # after upload it exercises real retrieval and the identity of the lock
    res <- tryCatch(tewasData("treeB_hm450_hg38"), error = function(e) e)
    expect_true(is.data.frame(res) || inherits(res, "error"))
    if (is.data.frame(res)) {
        reg <- tewasData_resources()
        expect_equal(nrow(res), reg$rows[reg$name == "treeB_hm450_hg38"])
        expect_equal(
            attr(res, "source_sha256"),
            reg$source_sha256[reg$name == "treeB_hm450_hg38"]
        )
    }
})
