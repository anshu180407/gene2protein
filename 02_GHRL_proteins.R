library(ensembldb)
library(AnnotationHub)

ah <- AnnotationHub()
edb = ah[["AH119325"]] 
gene_of_interest <- "ENSG00000157017" 

# List all proteins
ghrl_proteins <- proteins(edb, filter = ~ gene_id == gene_of_interest)
proteins_list <- ghrl_proteins$protein_id
print("GHRL Proteins:")
print(proteins_list)

# Write to file
write.table(proteins_list, file = "GHRL_proteins.tsv", sep = "\t", row.names = FALSE, col.names = FALSE, quote = FALSE)
