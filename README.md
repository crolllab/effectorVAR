![alt text](https://github.com/crolllab/effectorVAR/blob/main/logo.png?raw=true)

Tracking effector gene variation across genome panels
=====================================================

**effectorVAR** is a [Nextflow](https://www.nextflow.io/) pipeline that assembles Illumina genomes de novo (or takes existing assemblies), checks assembly quality, and searches every genome for one or more query genes. For each query it extracts the hits, aligns them, builds trees and, optionally, recovers the exact coding sequences, classifies them as intact or truncated, and groups them into isoforms. It accepts paired-end reads from local files, NCBI/ENA SRA accessions, or pre-assembled scaffolds. Optional modules add a BUSCO species tree, a paralog check of the hits, read coverage at the query locus of a reference genome, and the transposable elements next to each hit.

Please report any issues or share feature requests on the [GitHub Issues](https://github.com/crolllab/effectorVAR/issues) page.

## Installation and documentation

All documentation is here on the [effectorVAR site](https://crolllab.github.io/effectorVAR/).

See the [Getting started](https://crolllab.github.io/effectorVAR/getting-started/) guide for installation instructions, example commands and input file formats. The [Configuration](https://crolllab.github.io/effectorVAR/configuration/) page has a detailed description of all parameters and options. The [Output files](https://crolllab.github.io/effectorVAR/output/) page describes the output files in detail, and the [Methods](https://crolllab.github.io/effectorVAR/methods/) page what each step does. The [HPC & utilities](https://crolllab.github.io/effectorVAR/resources/) page has recommendations for running on clusters. Release notes are in the [Changelog](https://crolllab.github.io/effectorVAR/changelog/).

## How to cite

If you use effectorVAR in your research, please cite the preprint:

> Sampaio, A. M., Adjei, B., & Croll, D. (2026). effectorVAR: a pipeline for tracking effector diversity and evolution across fungal genomes. *bioRxiv*. [https://doi.org/10.64898/2026.11.30.770197](https://doi.org/10.64898/2026.11.30.770197)

[![bioRxiv preprint](https://img.shields.io/badge/bioRxiv-10.64898%2F2026.11.30.770197-b31b1b.svg)](https://doi.org/10.64898/2026.11.30.770197)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.23764357.svg)](https://doi.org/10.5281/zenodo.23764357)

The Zenodo DOI archives each software release. Please also cite the underlying tools listed in the [Software table](https://crolllab.github.io/effectorVAR/#software-used-by-effectorvar).
