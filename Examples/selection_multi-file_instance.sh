#!/usr/bin/env bash
# Auto-Generated .sh files from the original .md by Sparkle 0.9.5

## Algorithm selection with multi-file instances

# We can also run Sparkle on problems with instances that use multiple files. In this tutorial we will perform algorithm selection on instance sets with multiple files.

### Initialise the Sparkle platform

# Before initialising, change the objective from PAR10 to quality in Settings/sparkle_settings.ini so the platform initialises with the correct objective.
sparkle initialise

### Add instances

# Add instance files in a given directory, without running solvers or feature extractors yet. The directory should contain `instances.csv`, with one comma-separated row per logical instance: its name followed by its component file paths in order, for example Banking1,Banking1.model,Banking1.constraints.

sparkle add_instances Examples/Resources/CCAG/Instances/CCAG/

### Add solvers

# Add solvers (here for the constrained covering array generation (CCAG) problem) with a wrapper containing the executable name of the solver and a string of command line parameters, without running the solvers yet

# Each solver directory should contain the solver executable and a wrapper

sparkle add_solver Examples/Resources/CCAG/Solvers/TCA/
sparkle add_solver Examples/Resources/CCAG/Solvers/FastCA/

### Add feature extractor

# Similarly, add a feature extractor, without immediately running it on the instances

sparkle add_feature_extractor Examples/Resources/CCAG/Extractors/CCAG-features_sparkle/

### Compute features

# Compute features for all the instances

sparkle compute_features

### Run the solvers
# Run the solvers on all instances. For CCAG we measure quality, configured manually before initialisation above.

sparkle run_solvers --performance-data

### Construct a portfolio selector

# Make sure feature computation and solver performance computation are done before constructing the portfolio.

sparkle jobs

# Construct a portfolio selector, using the previously computed features and the results of running the solvers. We disable marginal-contribution filtering because FastCA and TCA can tie on the quality objective; otherwise both solvers could be removed as redundant.

sparkle construct_portfolio_selector --minimum-marginal-contribution 0
sparkle jobs  # Wait for the constructor to complete its computations

### Running the selector

#### Run on a single instance

# Run the portfolio selector on a *single* testing instance; the result will be printed to the command line if you add `--run-on local` to the command. We again set the objective to quality. Note: Currently only works for added instances.

sparkle run_portfolio_selector --selection-scenario Output/Selection/MultiClassClassifier_RandomForestClassifier/FastCA_TCA/ --instance Examples/Resources/CCAG/Instances/CCAG/Banking1 --run-on local

#### Run on an instance set

# Run the portfolio selector on a testing instance *set*. We again set the objective to quality. Note: Currently only works for added instances.

sparkle run_portfolio_selector --selection-scenario Output/Selection/MultiClassClassifier_RandomForestClassifier/FastCA_TCA/scenario.txt --instance Examples/Resources/CCAG/Instances/CCAG/

#### Generate a report

# Wait for the portfolio selector to be done running on the testing instance set

sparkle jobs

# And run the generate report command

sparkle generate report
