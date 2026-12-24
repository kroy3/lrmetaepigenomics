# nf-core/lrmetaepigenomics: Changelog

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## v1.0.0dev - [unreleased<!-- TODO nf-core: replace with date on release -->]

Initial release of nf-core/lrmetaepigenomics, created with the [nf-core](https://nf-co.re/) template.

### `Added`

- Initial pipeline scaffold created from `nf-core/tools` v4.2.2 template (`nf-core/lrmetaepigenomics`).
- Input samplesheet schema (`sample,bam,bai,assembly`) for basecalled long-read `modBAM` and metagenomic assembly inputs.
- Initial pipeline documentation (`README.md`) outlining the long-read metaepigenomics workflow and upstream basecalling recommendations.
- Snapshot for the default pipeline test (`tests/default.nf.test.snap`).

### `Fixed`

- `GTDBTK_CLASSIFYWF`: pass `--extension fa.gz` so GTDB-Tk finds the MetaBAT2 bins, and run it on bins only instead of falling back to the whole assembly when no bins are produced.
- `NANOMOTIF_FIND_MOTIFS`: stop relabelling 4mC calls (ChEBI `21839`) as 6mA (`a`). nanomotif supports `21839` natively, so 4mC rows are now passed through unchanged; only codes nanomotif cannot handle (e.g. `h`, 5hmC) are dropped.

### `Dependencies`

### `Deprecated`
