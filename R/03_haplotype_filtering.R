library(geneHapR)

filter_rare_haplotypes <- function(hap_result, minimum_frequency = 5) {

  if (minimum_frequency < 1) {
    stop("Minimum frequency must be at least 1.")
  }

  filtered_haplotypes <- filter_hap(
    hap_result,
    rm.mode = "freq",
    freq.min = minimum_frequency
  )

  filtered_summary <- hap_summary(filtered_haplotypes)

  list(
    haplotypes = filtered_haplotypes,
    summary = filtered_summary
  )
}

save_filtered_haplotypes <- function(hap_summary, output_dir = "results/tables") {

  dir.create(
    output_dir,
    recursive = TRUE,
    showWarnings = FALSE
  )

  output_file <- file.path(
    output_dir,
    "filtered_haplotype_summary.tsv"
  )

  write.table(
    hap_summary,
    file = output_file,
    sep = "\t",
    row.names = TRUE,
    col.names = NA,
    quote = FALSE
  )

  message("Filtered haplotype summary saved to: ", output_file)
}
