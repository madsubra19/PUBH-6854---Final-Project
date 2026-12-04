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
Model used:
Tool Used:

## Prompts  used 



### Verification of answers

## Madhan AI Usage
Model used:
Tool Used:

## Prompts  used 



### Verification of answers
