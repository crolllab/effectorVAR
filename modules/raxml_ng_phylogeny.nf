// Build a maximum-likelihood phylogeny from a BUSCO supermatrix with RAxML-NG.
// Input: supermatrix FASTA and NEXUS partition file from BuildSupermatrix.
// Output: RAxML-NG result files including the best tree and support values.
process RaxmlNgPhylogeny {
    tag "RAxML-NG BUSCO phylogeny"
    errorStrategy { task.attempt <= 6 ? 'retry' : 'ignore' }
    maxRetries 6
    publishDir "${params.outdir}/5_busco_phylogeny", mode: 'copy'

    input:
    path supermatrix
    path partitions

    output:
    path "busco_phylogeny.*", emit: results

    script:
    """
    set -euo pipefail

    n_taxa=\$(grep -c '^>' ${supermatrix})
    # RAxML-NG refuses alignments with fewer than 4 sequences
    if [ "\$n_taxa" -lt 4 ]; then
        echo "Insufficient taxa (\$n_taxa) for RAxML-NG — need at least 4 (use --busco_tree iqtree for 3)" > busco_phylogeny.log
        exit 0
    fi

    # Convert NEXUS charset block to RAxML-NG partition format (LG+G per gene — protein model)
    awk '/charset/{gsub(/[;]/,""); split(\$0,a," = "); locus=a[1]; sub(/^ +charset +/,"",locus); print "LG+G, " locus " = " a[2]}' \\
        ${partitions} > partitions.raxml

    # --threads auto{N}: Slurm CPUs are often hyperthreads (16 CPUs = 8 physical
    # cores). With a fixed --threads N above the physical core count, RAxML-NG
    # 2.0.4 can abort with 'CPU core oversubscription detected' on a busy node;
    # auto{N} lets it choose up to N threads without that check.
    raxml-ng \\
        --all \\
        --msa ${supermatrix} \\
        --model partitions.raxml \\
        --bs-trees 200 \\
        --tree pars{10} \\
        --threads 'auto{${task.cpus}}' \\
        --prefix busco_phylogeny \\
        --redo
    """
}
