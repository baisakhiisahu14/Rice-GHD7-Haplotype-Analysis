library(geneHapR)

create_haplotype_network <- function(haplotypes, accession_info) {

  hap_network_data <- haplotypes

  hap_network_data[hap_network_data == "DEL"] <- "N"

  hap_network <- get_hapNet(
    hap_network_data,
    AccINFO = accession_info,
    groupName = "Subpopulation",
    na.label = "Unknown"
  )

  plotHapNet(
    hapNet = hap_network,
    scale = "log10",
    show.mutation = 2,
    pie.lim = c(2, 10),
    cex = 0.2,
    link.width = 1,
    col.link = 2,
    legend = TRUE
  )

  return(hap_network)
}
