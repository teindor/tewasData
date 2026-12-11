# tewasData 0.99.0

* First version. Two resources, both hg38, both converted 1:1 from a locked
  table and checked against its sha256:
  - `treeB_hm450_hg38`: Tree B for the 450K array (the V20 lock of tewas):
    449,659 probes in 2,923 TADs, 160,231 of them in 53,527 tier-1 units.
  - `treeB_epic_hg38`: Tree B for the EPIC arrays, locked 2026-12-05:
    956,030 probes. The 449,659 rows of `treeB_hm450_hg38` are in it
    unchanged; 506,371 probes that are on EPIC v2 and not on the 450K are
    added, 48,067 of them with a tier-1 unit.
* The decisions behind the EPIC map and the reason for each are in
  `inst/extdata/treeB_epic_hg38.README.md`.
