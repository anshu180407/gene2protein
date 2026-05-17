# Master script to run all steps of the assignment for GHRL (ENSG00000157017)
# Run these source files sequentially in your R environment

cat("Looking into GHRL gene...\n\n")

cat(">> Running step 1: Transcripts\n")
source("01_GHRL_transcripts.R")

cat("\n>> Running step 2: Proteins\n")
source("02_GHRL_proteins.R")

cat("\n>> Running step 3: Protein Genome Mapping\n")
source("03_GHRL_protein_genome_map.R")

cat("\nAll scripts have been executed successfully! Check the generated TSV files in this directory.\n")
