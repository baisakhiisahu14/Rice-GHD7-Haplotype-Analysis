library(geneHapR)

plot_linkage_disequilibrium <- function(haplotypes, annotation) {

  ld_haplotypes <- filter_hap(
    haplotypes,
    rm.mode = "haplotype",
    haplotype.rm = "H004"
  )

  plotHapTable(ld_haplotypes)

  plot_LDheatmap(
    hap = ld_haplotypes,
    gff = annotation,
    Chr = "chr07",
    start = 9152377,
    end = 9155030,
    SNP.name = TRUE,
    snpmarks_height = 0.01,
    title = "OsGHD7",
    geneMapLabelY = 0.8,
    geneMapLabelX = 0.1,
    map.height = 0.02,
    geneMapLocation = 0.3,
    cex_snpname = 0.7,
    add.map = TRUE,
    color_snp = "black",
    color_gmodel = "grey",
    color_snpname = "black",
    colorLegend = TRUE,
    LDmeasure = "r"
  )

  return(ld_haplotypes)
}
