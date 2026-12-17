library(geneHapR)

import_project_data <- function(data_dir = "data/raw") {

  genotype_file <- file.path(data_dir, "genotype.csv")
  annotation_file <- file.path(data_dir, "transcripts.gff")
  accession_file <- file.path(data_dir, "AccINFO.txt")
  phenotype_file <- file.path(data_dir, "Phenotype.txt")

  required_files <- c(
    genotype_file,
    annotation_file,
    accession_file,
    phenotype_file
  )

  missing_files <- required_files[!file.exists(required_files)]

  if (length(missing_files) > 0) {
    stop(
      "Missing required input files: ",
      paste(missing_files, collapse = ", ")
    )
  }

  genotype <- read.csv(
    genotype_file,
    check.names = FALSE,
    stringsAsFactors = FALSE
  )

  annotation <- import_gff(
    annotation_file,
    format = "GFF"
  )

  accession_info <- import_AccINFO(accession_file)

  phenotype <- import_AccINFO(phenotype_file)

  list(
    genotype = genotype,
    annotation = annotation,
    accession_info = accession_info,
    phenotype = phenotype
  )
}
