# tewasData

ExperimentHub companion to [tewas](https://github.com/teindor/tewas): the
locked tree maps (Tree B: TAD > DMR > probe, hg38) that tewas tests DNA
methylation on. They are too large to ship inside a Bioconductor software
package.

```r
library(tewasData)
tewasData_resources()        # what is served, with the sha256 of each lock
tree <- getTreeBEpic()       # fetched once, cached by the Hub
```

Air-gapped or pinned setups can serve the same files from a directory:

```r
options(tewasData.local = "/path/to/rds")
```

| resource | probes | what it is |
|---|---|---|
| `treeB_hm450_hg38` | 449,659 | the map for the 450K array (V20 lock) |
| `treeB_epic_hg38` | 956,030 | the map for the EPIC arrays (locked 2026-12-05); holds the 450K map unchanged |

Columns: `cpg`, `chr`, `pos` (hg38, 1-based), `tad_id`, `tad_start`,
`tad_end`, `tad_consensus`, `dmr1_unit`, `dmr1_source`. An empty `dmr1_unit`
means the probe has no catalog unit; tewas then groups it from the data.

The resources are built by `inst/scripts/make-data.R` from the locked
tables, which it checks against their sha256 and converts without loss.
The decisions behind the EPIC map, each with its reason, are in
`inst/extdata/treeB_epic_hg38.README.md`. No participant data are in this
package: the maps are built from published resources and probe positions.

## Where the files are

The two `.rds` files are archived on Zenodo, with a sha256 manifest and the
decision README: <https://doi.org/10.5281/zenodo.25093133> (all versions);
version 0.99.0 is <https://doi.org/10.5281/zenodo.25093134>. The ExperimentHub
metadata of this package (`inst/extdata/metadata.csv`) points at that record.

## Sources and attribution

The maps are derived tables: probe identifiers, hg38 positions, domain
coordinates and unit labels. They hold no measurement and no participant
data. Every membership comes from one of the published resources below;
please cite them when you use the maps.

- **Domains (TADs).** GM12878 in situ Hi-C of Rao et al. (2014), Cell
  159:1665-1680, doi:10.1016/j.cell.2014.11.021; hg38 domain track as
  distributed by the 3D Genome Browser (downloaded 2026-09-19; Yu et al.
  2026, Nucleic Acids Res 54:D48-D54, doi:10.1093/nar/gkaf1109).
- **Co-methylated regions (units `CB450_*`, `CBEPIC_*`).** CoMeBack: Gatev
  et al. (2020), Bioinformatics 36:2675-2683,
  doi:10.1093/bioinformatics/btaa049, supplementary tables.
- **Correlated methylation units (units `JJEPIC_*`, `JJ450_*`).** Jajoo et
  al. (2023), Research Square preprint, doi:10.21203/rs.3.rs-2852818/v1
  (CC BY 4.0), blood tables.
- **Probe positions.** The hg38 Infinium manifests of the Zhou lab (SeSAMe
  annotation; Zhou, Laird and Shen 2017, Nucleic Acids Res 45:e22,
  doi:10.1093/nar/gkw967), checked against release v8.1.

The package code is under the MIT license and the Zenodo record under
CC BY 4.0. The catalogs the maps are derived from remain the work of their
authors.
