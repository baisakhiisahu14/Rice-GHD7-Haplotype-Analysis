# Data Dictionary

This document describes the input datasets used in the OsGHD7 haplotype analysis in rice.

## 1. Genotype Data

**File:** `genotype.csv`

Contains SNP genotype information for the OsGHD7 genomic region on chromosome 7.

- Rows represent genetic markers.
- Columns represent rice accessions and marker information.
- Used for identifying haplotypes with the `geneHapR` package.

## 2. Phenotype Data

**File:** `Phenotype.txt`

Contains phenotypic measurements associated with rice accessions.

- `id_name`: Rice accession identifier.
- `Grain_width`: Grain width measurement.

Used to investigate associations between identified haplotypes and grain width.

## 3. Accession Information

**File:** `AccINFO.txt`

Contains metadata associated with rice accessions.

- `Cultivar ID`: Accession identifier.
- `Subpopulation`: Population group.
- `Longitude`: Geographic longitude.
- `Latitude`: Geographic latitude.

Used for population grouping, haplotype network visualization, and geographic distribution analysis.

## 4. Gene Annotation

**File:** `transcripts.gff`

Contains genomic annotation information used to visualize the OsGHD7 gene model and locate genetic variation within the genomic region.

## Data Availability

The original datasets are not included in this repository. Users must obtain the files from authorized sources and place them in the `data/raw/` directory before running the analysis.

**Note:** The descriptions above reflect the documented input fields and intended analysis workflow. Additional columns may be present in the original datasets.
