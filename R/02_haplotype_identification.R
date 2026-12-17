library(geneHapR)

identify_haplotypes <- function(genotype_data) {

  hap_result <- table2hap(
    genotype_data,
    hapPrefix = "H",
    pad = 3,
    hetero_remove = TRUE,
    na_drop = TRUE
  )

  hap_summary <- hap_summary(hap_result)

  list(
    haplotypes = hap_result,
    summary = hap_summary
  )
}

save_haplotype_summary <- function(hap_summary, output_dir = "results/tables") {

  dir.create(
    output_dir,
    recursive = TRUE,
    showWarnings = FALSE
  )

  output_file <- file.path(
    output_dir,
    "haplotype_summary.tsv"
  )

  write.table(
    hap_summary,
    file = output_file,
    sep = "\t",
    row.names = TRUE,
    col.names = NA,
    quote = FALSE
  )

  message("Haplotype summary saved to: ", output_file)
}
