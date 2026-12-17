# Methodology

## OsGHD7 Haplotype Analysis in Rice

### 1. Study Overview

This project investigates genetic variation in the rice **OsGHD7** gene region using haplotype analysis. The workflow uses SNP genotype data, accession metadata, phenotypic information, and gene annotation.

The analysis is performed using the R programming language and the `geneHapR` package.

### 2. Data Preparation

The analysis requires four input files:

- `genotype.csv`: SNP genotype data for the OsGHD7 region.
- `Phenotype.txt`: Phenotypic measurements, including grain width.
- `AccINFO.txt`: Accession metadata, including subpopulation and geographic coordinates.
- `transcripts.gff`: Gene annotation information.

### 3. Haplotype Identification

The genotype data are converted into haplotype information using the `table2hap()` function from `geneHapR`.

The workflow uses:
- Haplotype prefix: `H`
- Three-digit haplotype numbering
- Removal of heterozygous sites
- Removal of missing genotype data

### 4. Haplotype Filtering

Haplotypes are filtered based on their frequency.

The documented workflow uses a minimum frequency threshold of 5 to remove rare haplotypes from selected downstream analyses.

### 5. Gene Model Visualization

The gene annotation file is used to visualize the OsGHD7 gene model and the distribution of genetic variation across the target genomic region.

### 6. Haplotype Network Analysis

A haplotype network is constructed to examine relationships among identified haplotypes.

Accession metadata, particularly subpopulation information, are incorporated into the network visualization.

### 7. Geographic Distribution

Geographic coordinates from the accession metadata are used to visualize the distribution of selected haplotypes.

### 8. Phenotype Association

Haplotype information is compared with the grain width phenotype using the `hapVsPheno()` function.

The workflow includes statistical comparison and visualization of phenotype distributions among haplotypes.

### 9. Linkage Disequilibrium Analysis

Linkage disequilibrium is visualized across the OsGHD7 genomic region using the `plot_LDheatmap()` function.

The documented workflow excludes haplotype H004 from this analysis because the original script specifies this exclusion for the LD calculation.

### 10. Software

- R
- `geneHapR`

**Note:** This document describes the workflow implemented in the original analysis script. Numerical findings and figures should be reported only after the analysis has been successfully reproduced.
