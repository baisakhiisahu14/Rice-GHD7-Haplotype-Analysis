library(geneHapR)

plot_haplotype_geography <- function(haplotypes, accession_info) {

  hapDistribution(
    hap = haplotypes,
    AccINFO = accession_info,
    hapNames = c("H001", "H002", "H003"),
    LON.col = "Longitude",
    LAT.col = "Latitude",
    symbolSize = 0.9,
    lty.pie = 0,
    borderCol.pie = 1,
    lwd.pie = 1,
    lwd = 1,
    cex.legend = 1,
    symbol.lim = c(3, 6),
    label.col = "black",
    label.cex = 0.8,
    label.font = 2,
    hap.color = c("red", "green", "blue")
  )
}
