# Install required packages (uncomment if running for the first time)
# if (!require("BiocManager", quietly = TRUE))
#     install.packages("BiocManager")
# BiocManager::install(c("ensembldb", "AnnotationHub"))

library(ensembldb)
library(AnnotationHub)

ah <- AnnotationHub()
edb = ah[["AH119325"]] 
gene_of_interest <- "ENSG00000157017" 

# List all transcripts
ghrl_transcripts <- transcripts(edb, filter = ~ gene_id == gene_of_interest)
transcripts_list <- ghrl_transcripts$tx_id
print("GHRL Transcripts:")
print(transcripts_list)

# Write to file
write.table(transcripts_list, file = "GHRL_transcripts.tsv", sep = "\t", row.names = FALSE, col.names = FALSE, quote = FALSE)
