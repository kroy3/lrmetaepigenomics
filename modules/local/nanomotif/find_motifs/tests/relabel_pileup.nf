// Test helper: the test data has almost no 4mC signal, so relabel the 5mC rows ('m') as 4mC ('21839')
// to get a strong 4mC motif. The original 4mC rows become 5hmC ('h'), which Nanomotif does not support.
process RELABEL_PILEUP {
    tag "$meta.id"
    label 'process_single'

    conda "${moduleDir}/../environment.yml"
    container "${ workflow.containerEngine in ['singularity', 'apptainer'] && !task.ext.singularity_pull_docker_container ?
        'https://depot.galaxyproject.org/singularity/nanomotif:1.1.2--pyhdfd78af_0' :
        'quay.io/biocontainers/nanomotif:1.1.2--pyhdfd78af_0' }"

    input:
    tuple val(meta), path(pileup)

    output:
    tuple val(meta), path("relabelled.bed.gz"), emit: bedgz

    script:
    """
    gzip -dc ${pileup} \\
        | awk 'BEGIN { FS = OFS = "\\t" } \$4 == "21839" { \$4 = "h" } \$4 == "m" { \$4 = "21839" } { print }' \\
        | gzip -n > relabelled.bed.gz
    """
}
