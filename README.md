# SparseCDSfold 

SparseCDSfold is a tool based on a sparse dynamic programming algorithm for designing a coding sequences (CDS) that encodes a gvien protein sequence via simultaneous optimization of RNA secondary structure stability and codon usage.

## Installation instructions

### Prerequisites

* Compiler: `gcc/g++` (version 7.0 or higher recommended)
* Build Tool: `make`

### Compiling from source 

#### 1. Navigate to the source directory (e.g., SparseCDSfold or SparseCDSfold-main) and compile the program: 

```
cd SparseCDSfold*
make
```

#### 2. Verify compilation:

```
./SparseCDSfold -h
```

If successful, this will display the help message and available command-line options.

## Usage instructions

```
./SparseCDSfold [options] <input_file>
```

### Input file

The `input_file` is an amino acid sequence file in FASTA format, as shown in the example below:

```
>P38393
MIAHHFGTDEIPRQCVTPGDYVLHEGRTYIASANNIKKRKLYIRNLTTKTFITDRMIKVFLGRDGLPVKAESW
```
### Options

#### 1. Output file:

```
-o <output_file>
```

The `-o` option (lowercase o) specifies the output file name (`output_file`) containing SparseCDSfold results in plain text. If `-o` is not provided, the default output file is `result.txt`.

#### 2. Objective function:

```
-O <objective_function>
```

The `-O` option (uppercase O) specifies the objective function for simultaneous optimization of MFE (Minimum Free Energy) and CAI (Codon Adaptation Index). The parameter `objective_function` must be set to either `LD` (default) or `DN`.

* `LD`: LinearDesign objective function `MFE − lambda × l × log(CAI)`, where `l` is the amino acid sequence length and `lambda` is a real value ranging from 0 to ∞.

* `DN`: DERNA objective function `lambda × MFE − (1 − lambda) × l × log(CAI)`, where `lambda` is a real value ranging from 0 to 1.

The parameter `lambda` is used to balance the relative contribution of MFE and CAI.

#### 3. Codon usage file:

```
-c <codon_usage_file> 
```

`codon_usage_file` is a CSV file containing three fields: codon triplet, amino acid, and relative frequency. The first line may begin with `#` to indicate a comment. An example is provided below.

```
# codon triplet, amino acid, relative frequency
GCU,A,0.26
GCC,A,0.4
GCA,A,0.23
GCG,A,0.11
...
```

If `-c` is not specified, `codon_usage_file` defaults to `codon_usage_freq_table_human.csv`.

#### 4. Lambda value:

```
-l <lambda>
```

`lambda` is a non-negative real-valued scaling parameter that balances MFE and CAI in the optimization objective.

* With LinearDesign objective (`-O LD`): 
    * Default: `lambda = 0`. 
    * Weight: MFE = 1 and CAI = `lambda`. 
    * Effect: Larger `lambda` values increase CAI contribution.

* With DERNA objective (`-O DN`): 
    * Default: `lambda = 1`. 
    * Weight: MFE = `lambda` and CAI = 1 - `lambda`. 
    * Effect: Larger `lambda` values increase MFE contribution.

## Examples

### 1. Executing SparseCDSfold with LinearDesign objective function:

```
./SparseCDSfold -O LD -c codon_usage_freq_table_human.csv -l 4 -o output_LD.txt example/P38393.fasta
```

Output: `cat output_LD.txt`

```
Amino acid file: example/P38393.fasta
Codon usage table: codon_usage_freq_table_human.csv
Objective function: LinearDesign
Lambda: 4.0000
Coding sequence and its secondary structure:
AUGAUCGCCCACCACUUUGGGACCGAUGAGAUCCCUCGGCAGUGCGUGACCCCCGGGGAUUACGUGCUGCACGAGGGCCGGACCUACAUCGCUUCCGCCAACAACAUCAA
GAAGCGGAAGCUGUACAUCCGGAACCUGACCACCAAGACCUUCAUCACCGACAGGAUGAUCAAGGUCUUCCUGGGCCGGGACGGCCUGCCCGUGAAGGCCGAGUCCUGG
.(.((((((((......))))..)))).)...((((((((((((((((((((...))).))))))))))).))))))(((((..((((..((((((((............
...))))))))))))..))))).......(((..((((((((.((((((....)).)))).))))))))..))).((((((((((((........)))))..)))))))
Folding free energy: -100.800 kcal/mol
CAI: 0.965
Total runtime: 0.508 s
```

### 2. Executing SparseCDSfold with DERNA objective function:

```
./SparseCDSfold -O DN -c codon_usage_freq_table_human.csv -l 0.0025 -o output_DN.txt example/P38393.fasta
```

Output: `cat output_DN.txt`

```
Amino acid file: example/P38393.fasta
Codon usage table: codon_usage_freq_table_human.csv
Objective function: DERNA
Lambda: 0.0025
Coding sequence and its secondary structure:
AUGAUCGCCCACCACUUUGGGACCGAUGAGAUCCCUCGGCAGUGCGUGACCCCCGGGGAUUACGUGCUGCACGAGGGCCGGACCUACAUCGCUUCCGCCAACAACAUCAA
GAAGCGGAAGCUGUACAUCCGGAACCUGACCACCAAGACCUUCAUCACCGACAGGAUGAUCAAGGUCUUCCUGGGCCGGGACGGCCUGCCCGUGAAGGCCGAGUCCUGG
.(.((((((((......))))..)))).)...((((((((((((((((((((...))).))))))))))).))))))(((((..((((..((((((((............
...))))))))))))..))))).......(((..((((((((.((((((....)).)))).))))))))..))).((((((((((((........)))))..)))))))
Folding free energy: -100.800 kcal/mol
CAI: 0.965
Total runtime: 0.501 s
```

## Contact information

Corresponding author: Prof. Chin Lung Lu (Email: cllu@cs.nthu.edu.tw)
