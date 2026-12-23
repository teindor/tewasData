# tewasData 0.99.1

* `metadata.csv` names Bioconductor 3.25, the version for which the resources
  are first submitted, and describes the maps in plain words. The resources, their
  titles and their hashes are unchanged.
* The vignette says what a tree map is, how the two maps were made and what they
  should not be used for. The provenance of the code is stated.
* The Israel Science Foundation (grant 1988/25) is named as funder.

# tewasData 0.99.0

* First version. Two resources, both hg38, both converted 1:1 from a
  table that is identified by its sha256:
  - `treeB_hm450_hg38`: the map for the 450K array:
    449,659 probes in 2,923 TADs, 160,231 of them in 53,527 cataloged
    regions.
  - `treeB_epic_hg38`: the map for the EPIC arrays:
    956,030 probes. The 449,659 rows of `treeB_hm450_hg38` are in it
    unchanged; 506,371 probes that are on EPIC v2 and not on the 450K are
    added, 48,067 of them in a cataloged region.
