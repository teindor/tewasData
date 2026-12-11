# treeB_epic_hg38.tsv.gz: the EPIC part of the tewas tree map (Tree B: TAD > DMR > probe), hg38

LOCKED by the PI (Tsachi Ein-Dor) on 2026-12-05, 19:21 Israel time. The lock is by sha256, not by name.

- sha256 of this gz file (gzip -n): 7ceca73124ef6b68745a45f2a0928190364caa4676733ed44c46833bc19becdf
- sha256 of its text: 0f48161d195e6e58fcea09047ac4add133c963acac0b15ebfc2468c6ff455adb
- 956,030 rows, nine columns: cpg chr pos tad_id tad_start tad_end tad_consensus dmr1_unit dmr1_source
- Built by R/131b_build_treeB_epic.R (sha256 b317077db3e2c87d41c0bd7a32d98f2fb04013d6c49e6061b987ab82732d735d) as external/treeB_epic_hg38_cap500.tsv.gz,
  given this plain name by R/136 on the PI's word. Public sources only; no Alpha data.
- It contains the frozen 450K table (treeB_hm450_hg38.tsv.gz, V20 lock, sha256 dc93cab7...b68d) byte for byte, 449,659 rows, plus 506,371
  rows for probes that are on the EPIC array and not on the 450K. The 450K table itself is unchanged and stays the 450K lock.
- Nothing reads this file yet. Pointing the engine at it needs its own ruling.

## Each decision and its reason

1. The 450K rows are kept exactly as frozen. Reason: the 450K map is locked (V20); results already obtained on it must not move.
   The 39 probes whose EPIC v2 design maps elsewhere keep the frozen position (PI, 2026-12-03).
2. EPIC-only probes enter with the hg38 position of the EPIC v2 probe map and the frozen TAD that holds it; outside every frozen TAD they
   are not in the table. Reason: the frozen build's own rule; TADs come from databases only; probes belong by location (PI principles).
   All positions were checked against the SeSAMe annotation v8.1 (R/132): all equal.
3. Tier-1 units come from blood catalogs, never from association in the study data. CoMeBack's EPIC-only units (S4, 2 kb) are added as
   new units (CBEPIC_...), 26,459 probes in 11,785 units. A unit never crosses a TAD. (PI, 2026-12-03.)
4. An EPIC-only probe that Jajoo's EPIC blood sheet groups with 450K probes JOINS the frozen unit of its nearest 450K partner; frozen
   units win and no two frozen units are merged. Reason: the bridge test (R/130) was undecided on whether units that Jajoo links behave
   as one (index 0.462, CI 0.431 to 0.507), and undecided means do not act. (PI, 2026-12-03.)
5. THE CAP: a probe joins only if that nearest frozen partner is within 500 bp; 21,608 probes joined, 12,448 beyond the cap stay without a
   tier-1 unit. (PI, 2026-12-05: "500 it is".) Reason: joins were measured by distance in three independent blood sets (R/133b, R/135).
   Up to 500 bp the joined pairs co-vary like true unit members in each of the three sets on its own (index 0.60 to 1.20; the line is .50).
   From 500 bp to 1 kb the sets disagree (0.26 to 0.88), and beyond 1 kb the joins are not supported. The reading fixed before R/135 (two
   sets pooled) would have allowed 1 kb, but one of those two sets shows excess even beyond 2 kb, so its upper bins are doubtful. A wrongly
   joined probe dilutes a blood-built unit; a probe left out is grouped from the data by the engine (tiers 2 and 3). The literature does
   not choose between 200 bp, 500 bp and 1 kb. The choice between 500 bp and 1 kb concerns 2,204 probes.
6. Four EPIC-only probes are left out of the table: cg01361899, cg16997328, cg18801637, cg22823189. Reason: their designs sit at two
   genomic positions, so the probe has no single location. (PI, 2026-12-05: "discard".)
7. Jajoo units made only of EPIC-only probes are left out, and EPIC-only probes without a catalog unit keep an empty unit (458,304), for
   the engine's tiers 2 and 3. Reason: Jajoo-only units were weaker in the test (R/130); none of the probes new on EPIC v2 is in a catalog.
8. The same blood-built tier 1 is used for adult saliva (R/129b: 0.906 of the blood structure) and, by the PI's ruling of 2026-12-05, for
   children's saliva (R/134b: child buccal 0.548, the low end; no matched child blood and saliva data exist).

## The comparison file

treeB_epic_hg38_nocap_comparison.tsv.gz (sha256 043344d1efa2f4877e77e815873294fb425e3937e8e61d8536a1e545976d8011) is R/131's first build, with
no cap and with the four probes. It was never locked and must not be used for analysis. It is kept on the PI's word as the baseline:
it differs from the locked file by the four probes (absent here) and by the 12,448 joins beyond the cap (empty unit here); nothing else.

## Where the record is

Project "New EWAS engine": claude/tree-map-watch-2026-12-status.md (rulings, evidence, kits), claude/tree-map-watch-2026-12-build.md
(this file's build and checks), claude/tree-map-undermine-2026-12-05.md (the literature on the cap).
