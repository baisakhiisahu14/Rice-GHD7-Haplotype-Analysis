source("R/01_import_data.R")
source("R/02_haplotype_identification.R")
source("R/03_haplotype_filtering.R")
source("R/04_gene_model_visualization.R")
source("R/05_haplotype_network.R")
source("R/06_geographic_distribution.R")
source("R/07_phenotype_association.R")
source("R/08_linkage_disequilibrium.R")

run_analysis <- function() {

  data <- import_project_data()

  genotype <- data$genotype
  annotation <- data$annotation
  accession_info <- data$accession_info
  phenotype <- data$phenotype

  hap_result <- identify_haplotypes(genotype)

  save_haplotype_summary(hap_result$summary)

  filtered_result <- filter_rare_haplotypes(
    hap_result$haplotypes,
    minimum_frequency = 5
  )

  save_filtered_haplotypes(filtered_result$summary)

  plot_gene_model(
    annotation,
    filtered_result$haplotypes
  )

  create_haplotype_network(
    filtered_result$haplotypes,
    accession_info
  )

  plot_haplotype_geography(
    filtered_result$haplotypes,
    accession_info
  )

  phenotype_result <- analyze_haplotype_phenotype(
    hap_result$haplotypes,
    phenotype,
    phenotype_name = "Grain_width"
  )

  save_phenotype_results(phenotype_result)

  plot_linkage_disequilibrium(
    filtered_result$haplotypes,
    annotation
  )

  message("Rice GHD7 haplotype analysis completed.")

  invisible(list(
    haplotypes = hap_result,
    filtered = filtered_result,
    phenotype = phenotype_result
  ))
}

run_analysis()
