library(geneHapR)

plot_gene_model <- function(annotation, haplotypes) {

  displayVarOnGeneModel(
    gff = annotation,
    hap = haplotypes,
    Chr = "chr07",
    start = 9152377,
    end = 9155030
  )
}
