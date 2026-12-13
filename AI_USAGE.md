# AI Usage

## Andrew AI Usage
**Model used:** ChatGPT (GPT-6 version)

## Prompts  used 

**Prompt 1:** 
```
Error encountered when running the Snakefile while trying to join the AMRFinder output to the R script in the scripts folder. Explain possible reasons.  
CalledProcessError in file "/mnt/c/users/crawf/downloads/appcomphds/group_projectAMR/Snakefile", line 29:
Command 'set -euo pipefail;  Rscript --vanilla /mnt/c/users/crawf/downloads/appcomphds/group_projectAMR/.snakemake/scripts/tmpkpsls5uw.RScript_Visualization.R' returned non-zero exit status 1.
[Sat Nov 14 13:59:04 2026]
Error in rule analysis:
    message: None
    jobid: 2
    input: Results/AMRFinder_Output.tsv
    output: Results/AMR_R_HeatMap.png, Results/AMR_R_Bar.png
Removing output files of failed job analysis since they might be corrupted:
Results/AMR_R_HeatMap.png, Results/AMR_R_Bar.png
Shutting down, this might take some time.
```
**ChatGPT Response:**
"This tells us that **Snakemake successfully reached your R script**, but the R script failed during execution. The important part is `Rscript --vanilla ... R_Visualization.R returned non-zero exit status 1`. Exit status 1 means R encountered an error. It doesn't necessarily mean your Snakefile is incorrect."

**Suggested Fix:**
"The output shared is the final error summary. There should be another error message above this section identifying what went wrong inside R. Inside your R script, temporarily add: 
```{r}
print(snakemake@input)
print(snakemake@output)
print(getwd())
```
This will help check your R script paths. Can you share the R error message above `CalledProcessError`."

**My Edits/Response:**
The suggestion to use `snakemake@input` was helpful in prompting me to look into my script and double-check the joins between the Snakefile and the R script. From ChatGPT's response, I learned that the Exit status 1 error relates to an issue with the R script rather than the Snakefile; the import was successful, but the error occurred during export. I did not follow their suggested fix or share the next error, as the prior explanation helped me look at the export line and realize I had not defined what the output would be, which was already defined in my Snakefile as `heatmap`. As a result, I added `snakemake@input[["heatmap"]]` and did the same for barchart. 

**Prompt 2:**
```
Help address this error when trying to change my Snakefile from a known bacterial seq file to any file type using wildcard notation, using the attached current Snakefile as a reference. Do not provide the solution; I am looking for a strategy to work to resolve the current error.

uilding DAG of jobs...
WildcardError in rule all in file "/mnt/c/users/crawf/downloads/appcomphds/group_projectAMR/Snakefile", line 5:
Wildcards in input files cannot be determined from output files: (rule all, line 5, /mnt/c/users/crawf/downloads/appcomphds/group_projectAMR/Snakefile)
'fasta'
```
**ChatGPT Response:**
"This error means Snakemake cannot determine what {fasta} represents inside `rule all`. The likely issue is that the wildcard name in `expand()` does not match the name returned by `glob_wildcards()`, or that the variable was not defined correctly."

**Suggested Fix:**
"Make sure these three parts match. 1 At the top of your Snakefile: `SAMPLES = glob_wildcards("Data/{fasta}.fasta").fasta`. This captures the filenames without `.fasta`. 2. In rule all: `expand("Results/{fasta}_AMRFinder.tsv", fasta=SAMPLES)`. Notice {fasta} as the placeholder. 3. In your AMRFinder rule: `input: "Data/{fasta}.fasta"` `output: "Resuts/{fasta}_AMRFinder.tsv"`. All three use the same wildcard name. Include `print(SAMPLES)` to see if it prints an empty list."

**My Edits/Fix:**
I read through ChatGPT's response and suggested fix and agreed to change the wildcard in the rule all to expand it for each desired output type. This looked like creating `expand("results/{fasta}_Output.tsv", fasta=Data)` for the AMRFinder output and the visualization results. By including the expand function, it can repeat for each sequence data file, which I was not aware was a feature I could include, and it explains the appearance of the error within my gap of knowledge. The change allowed for any file matching filetype to have its name be the wildcard inserted into `{fasta}` location within the determined output listed in rule all. 

### Verification of answers

**Prompt 1:**
This was validated by changing the output method in the R script and successfully generating an R visualization without directly running the script, but rather by running the Snakefile. This can be viewed in the `Results` folder, which contains the data visualization. 

**Prompt 2:**
This was validated by running two additional data sequences, *Escherichia* and *Staphylococcus*, without explicitly specifying their file names in the Snakefile, as the wildcard accurately identified them and produced a clean workflow with no errors. 

## Nataly AI Usage
Model used: GPT-6 series
Tool Used: ChatGPT

## Prompts  used 

Prompt 1:

Can you help me download and navigate AMRFinderPlus?

**ChatGPT Response**
ChatGPT recommended installing AMRFinderPlus through Bioconda to maintain reproducibility. However, after identifying that my Mac uses an Apple Silicon processor, ChatGPT suggested an alternative installation method using Homebrew and compiling AMRFinderPlus from its source code. ChatGPT also provided instructions for installing the necessary dependencies, downloading and indexing the AMRFinderPlus database, and testing the software using the example FASTA file provided by NCBI.

**Suggested Fix**
During installation, I encountered an error while compiling AMRFinderPlus because a required Git submodule had not been initialized. ChatGPT suggested running the following commands to resolve the issue: 

git submodule update --init

make

Following successful installation, ChatGPT suggested verifying the software and database versions and conducting an initial test run to confirm that AMRFinderPlus was functioning correctly.

**My Edits/Response:** I followed the suggested installation instructions and successfully installed AMRFinderPlus version 4.2.7 and database version 2026-08-07.1. I executed the commands independently and verified the installation using the provided test sequence. I then used AMRFinderPlus to analyze the selected bacterial strains and examined the resulting TSV files. ChatGPT also assisted with navigating NCBI sequence records, understanding AMRFinderPlus output variables, troubleshooting command-line errors, and developing initial visualizations in RStudio. I executed and reviewed the generated code and incorporated the resulting files into our project workflow. Through this process, I developed a better understanding of AMRFinderPlus, its dependencies, and the limitations of interpreting genomic AMR determinants as indicators of phenotypic resistance.

**Verification of Answer:** I verified ChatGPT’s installation instructions by cross-referencing them with the official NCBI AMRFinderPlus GitHub Wiki, specifically the instructions for compiling from source and updating the database. I confirmed successful installation using amrfinder --version and amrfinder --database_version, which returned software version 4.2.7 and database version 2026-08-07.1, respectively. I also ran AMRFinderPlus using NCBI’s provided test FASTA file and confirmed that the program successfully generated a TSV output containing AMR-associated determinants. These steps verified that the installation and execution instructions provided by ChatGPT were functional on my macOS system.


## Madhan AI Usage
**Model used:** Claude(Opus 5.5)


## Prompts  used 
**Prompt 1:** 
```
Help give suggestions to fix graphs produced from this R script. 
[Pasted RScript_Visualization.R]

The Heatmap graphs produced from this code creates heatmaps where the x-axis looks squished, can you give suggestions on how to fix this? 

```
**Claude Response:**
Here are some suggested changes to the code that you can implement
**Suggested Fix:**

- Wrap the long drug-name labels with
  `Y <- gsub("/", "/\n", AMR_Data$Subclass, fixed = TRUE)` (and the same for
  `Class`). Putting a line break after each "/" stacks names like
  `AZITHROMYCIN/ERYTHROMYCIN/SPIRAMYCIN/TELITHROMYCIN` vertically, so the axis
  labels take up less width and the plot area gets more room.
- Set an explicit figure size with
  `ggsave(..., width = Fig_Width, height = Fig_Height)` where
  `Fig_Width <- max(7.5, 2.5 + 0.45 * length(X))`. This should keep bars and
  tiles a consistent size whether a sample has 2 genes or 12.
- Swap the heatmap's x and y axis label text, since the axis showing gene
  names was labelled "Subclasses of Drugs" and vice versa.
- Add `scale_y_continuous(breaks = function(lim) seq(0, ceiling(lim[2]), by = 1))`
  to the bar chart so the y-axis shows whole-number gene counts instead of
  0.25/0.50/0.75.

### Verification of answers
Out of the four suggestions, I implemented 3 to our current code. I used the
wrap long drug-name labels with `gsub` since it can be used to replace occurrences of a specified pattern and based on what I saw on the axis labels of the original graphs.
Then I also set an explicit figure size since this would help create more room for axis labels. 
The heatmap's x and y axis labels were swapped since the original image had them swapped. I corrected it 

Deleted the old plots in `Results/` and reran
`snakemake --cores 1`; checked that the heatmap and bar chart PNGs for all
three samples use the full figure area with readable labels.



