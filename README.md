Transcriptomics and Network Pharmacology of Nyctanthes arbor-tristis in Rheumatoid Arthritis

Nyctanthes arbor-tristis (Parijat) is used in traditional medicine for arthritis. This project is an in silico pipeline to find which of its phytochemicals may act against rheumatoid arthritis (RA).

Workflow

Curated 87 phytochemicals from IMPPAT, BIMP and the literature, then shortlisted 18 with reported anti-inflammatory or anti-arthritic activity.
Predicted human protein targets with BindingDB (11 compounds returned targets).
Annotated the plant transcriptome with TransDecoder and MapMan Mercator4 to identify biosynthetic enzymes.
Filtered targets for RA association using UniProt and built a compound-target-disease network in Cytoscape.
Ran differential expression analysis on GEO datasets (GSE55235 microarray, GSE89408 RNA-seq) with GEO2R, which showed MMP1 and MMP9 upregulated in RA.
Docked the candidate compounds into MMP1 and MMP9 with Schrödinger, validated against co-crystallised ligands.

Key result: Caffeic acid scored -7.897 kcal/mol against MMP9 (reference ligand: -8.903), making it a candidate for further experimental validation.

Tools: BindingDB, TransDecoder, Mercator4, UniProt, Cytoscape, GEO2R, R, Schrödinger

Topics (tags): bioinformatics network-pharmacology molecular-docking transcriptomics rheumatoid-arthritis drug-discovery phytochemicals

Note: this is a computational prediction only. No experimental validation was performed.
