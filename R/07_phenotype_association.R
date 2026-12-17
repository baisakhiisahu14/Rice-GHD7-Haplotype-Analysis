library(geneHapR)

analyze_haplotype_phenotype <- function(haplotypes, phenotype_data,
                                        phenotype_name = "Grain_width",
                                        minimum_frequency = 5) {

  significance_symbols <- list(
    cutpoints = c(0, 0.001, 0.01, 0.05, 1),
    symbols = c("***", "**", "*", "ns")
  )

  result <- hapVsPheno(
    hap = haplotypes,
    pheno = phenotype_data,
    symnum.args = significance_symbols,
    phenoName = phenotype_name,
    freq.min = minimum_frequency,
    mergeFigs = FALSE
  )

  return(result)
}

save_phenotype_results <- function(result, output_dir = "results/figures") {

  dir.create(
    output_dir,
    recursive = TRUE,
    showWarnings = FALSE
  )

  if (!is.null(result$plotHap)) {
    ggplot2::ggsave(
      file.path(output_dir, "phenotype_haplotype_plot.png"),
      plot = result$plotHap,
      width = 10,
      height = 7,
      dpi = 300
    )
  }

  if (!is.null(result$fig_pvalue)) {
    ggplot2::ggsave(
      file.path(output_dir, "phenotype_pvalue_heatmap.png"),
      plot = result$fig_pvalue,
      width = 10,
      height = 7,
      dpi = 300
    )
  }

  if (!is.null(result$fig_Violin)) {
    ggplot2::ggsave(
      file.path(output_dir, "phenotype_violin_plot.png"),
      plot = result$fig_Violin,
      width = 10,
      height = 7,
      dpi = 300
    )
  }

  if (!is.null(result$T.Result)) {
    write.csv(
      result$T.Result,
      file.path(output_dir, "phenotype_pairwise_tests.csv"),
      row.names = TRUE
    )
  }
}
