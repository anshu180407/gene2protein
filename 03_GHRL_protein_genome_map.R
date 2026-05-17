library(ensembldb)
library(AnnotationHub)

ah <- AnnotationHub()
edb = ah[["AH119325"]] 
gene_of_interest <- "ENSG00000157017" 
ghrl_proteins <- proteins(edb, filter = ~ gene_id == gene_of_interest)
proteins_list <- ghrl_proteins$protein_id

# Map protein products to genome coordinates
map_results <- proteinToGenome(proteins_list, edb)
print("Protein to genome map:")
print(map_results)

# Save to dataframe
map_df <- as.data.frame(map_results)
write.table(map_df, file = "GHRL_protein_to_genome_map.tsv", sep = "\t", row.names = FALSE, col.names = TRUE, quote = FALSE)
