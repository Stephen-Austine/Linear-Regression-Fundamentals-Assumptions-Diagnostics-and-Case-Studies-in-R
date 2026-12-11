# Linear Regression in R

### Fundamentals, assumptions, diagnostics, and worked examples

**Author:** [Stephen Austine](https://github.com/Stephen-Austine)<br>
**Language:** R<br>
**License:** MIT

This repository is a practical collection of R scripts and an R Markdown notebook for fitting, interpreting, and evaluating linear regression models. It moves from compact examples of `lm()` to models with multiple predictors, residual diagnostics, exploratory analysis, and predictions on held-out data.

The examples use familiar datasets such as `cars`, `mtcars`, `iris`, `state.x77`, and `Prestige`. They are intended to be readable and adaptable: each script can be explored on its own, and the diagnostic figures provide visual examples of common model checks.

> **Using this repository?** You are welcome to use, adapt, and share this code under the MIT License. If it helps you, please star the repository and reference or link to it in your work. Those are appreciated ways to support and credit the project; they are requests, not additional conditions of the MIT License.

## Contents

- [Project goals](#project-goals)
- [What you can learn](#what-you-can-learn)
- [Repository layout](#repository-layout)
- [Analysis guide](#analysis-guide)
- [Diagnostic figures](#diagnostic-figures)
- [Data](#data)
- [Requirements](#requirements)
- [Setup](#setup)
- [Running the examples](#running-the-examples)
- [Reproducibility and interpretation](#reproducibility-and-interpretation)
- [Known limitations](#known-limitations)
- [Contributing](#contributing)
- [Author](#author)
- [License](#license)

## Project goals

The goal is to make the reasoning behind an ordinary least-squares analysis easier to follow, not just to show a model formula. Across the repository, examples demonstrate how to:

1. Explore variables and relationships before fitting a model.
2. Express a regression model with R's formula syntax.
3. Read coefficient estimates, uncertainty, and model summaries.
4. Examine residuals to identify patterns that a summary statistic may hide.
5. Consider whether the model assumptions are plausible for the data.
6. Compare predictions with observed outcomes where a hold-out split is used.
7. Communicate analysis with plots and concise explanations.

The examples are small enough to modify. Replace a response, predictor, or dataset and use the same workflow as a starting point for your own analysis.

## What you can learn

### Model fitting and interpretation

The scripts introduce simple and multiple linear regression with `lm()`. Common examples include:

- Stopping distance as a function of car speed (`cars`).
- Fuel economy as a function of vehicle weight or other vehicle measurements (`mtcars`).
- Sepal measurements in the built-in `iris` dataset.
- State life expectancy and demographic predictors in `state.x77`.
- Occupational prestige as a function of education and income (`Prestige`).
- A simulated BMI example using age and sex as predictors.

For a model such as `lm(mpg ~ wt, data = mtcars)`, the intercept is the model's estimated response when `wt` is zero, and the slope is the estimated change in `mpg` for a one-unit increase in `wt`. Interpret coefficients in the units and range of the data; an intercept can be mathematically necessary without being meaningful in the observed setting.

Use `summary(model)` to inspect coefficient estimates, standard errors, test statistics, p-values, residual summaries, and measures such as R-squared. Use `anova(model)` when comparing nested models or examining an analysis-of-variance table, and consider the data and question before drawing conclusions from any single statistic.

### Assumptions and diagnostics

For a linear model, the familiar conditions concern the model errors and the relationship between the response and predictors. These checks are complementary: no one plot or test can establish that a model is appropriate.

| Condition | Useful checks in this repository | What to look for |
|---|---|---|
| Appropriate mean structure / linearity | Residuals vs. fitted plot; scatterplots | Residuals should not show a systematic curve or other omitted pattern. |
| Independent errors | Study design and data collection; autocorrelation checks when observations have an order | Dependence is primarily a question about how observations were collected. A plot alone cannot guarantee independence. |
| Approximately normal errors for small-sample inference | Normal Q-Q plot; residual histogram; Shapiro-Wilk test | Strong departures or extreme tails can affect some inferential procedures. Normality is not required for unbiased least-squares coefficient estimates. |
| Constant error variance | Scale-location plot; residuals vs. fitted plot; Breusch-Pagan test | Look for a roughly even residual spread rather than a funnel or changing variance. |
| Limited predictor collinearity in multiple regression | Variance inflation factor (VIF) | Large VIF values can indicate unstable coefficient estimates; interpret thresholds in context. |

R's standard diagnostic panel can be drawn with:

```r
model <- lm(mpg ~ wt, data = mtcars)
par(mfrow = c(2, 2))
plot(model)
par(mfrow = c(1, 1))
```

In `plot.lm()`, the default four panels are residuals vs. fitted, Normal Q-Q, scale-location, and residuals vs. leverage. They are useful for flagging issues, not automatic pass/fail tests.

The examples also demonstrate tools such as `shapiro.test()`, Durbin-Watson testing, Breusch-Pagan testing, and VIF. A small p-value is evidence against the test's null hypothesis under its assumptions; a large p-value does not prove that an assumption is true. Consider sample size, model purpose, data structure, and the diagnostic plots together.

### Prediction and error summaries

The simulated BMI notebook illustrates a train/test workflow: create a dataset, split observations, fit the model on the training portion, and generate predictions for the test portion. It also demonstrates common error summaries:

- **Mean squared error (MSE):** average squared prediction error, in squared response units.
- **Root mean squared error (RMSE):** square root of MSE, in the response's units.
- **R-squared:** a measure of variation explained in a particular dataset; it is not, by itself, a guarantee of predictive accuracy.

Prediction errors should be compared with the scale and context of the response. A split is only one estimate of out-of-sample performance; a different random split can yield different results.

## Repository layout

```text
.
├── data/                 # Notes about input datasets
├── earlier-versions/     # A retained earlier analysis version
├── images/               # Diagnostic plots used in this README
├── notebooks/            # R Markdown analysis
├── scripts/              # Standalone R examples and analysis scripts
├── install_packages.R    # Installs the packages used by the scripts
├── LICENSE               # MIT License
└── README.md
```

### Script and notebook guide

The `scripts/` directory contains focused examples that can be run individually:

| Topic | What to explore |
|---|---|
| Regression foundations | Theory notes, a minimal `lm()` example, regression-line and scatterplot snippets, and examples using test-score/sales data. |
| Multiple predictors | A two-predictor model and a state-level life-expectancy model using `state.x77`. |
| Cars and vehicle data | Correlation and regression examples using `cars` and `mtcars`, including a detailed assumptions walkthrough and a concise summary. |
| Model diagnostics | Explanations and snippets for residual plots, homoscedasticity, model summaries, and ANOVA summaries. |
| Other built-in datasets | Sepal-width/sepal-length examples using `iris`, and a log-length/log-weight regression example. |
| Prestige data | A multiple regression using `Prestige`, with residual diagnostics and VIF calculations. |
| Boston housing exploration | An exploratory analysis with pairwise plots and a correlation heat map. This analysis expects an external CSV; see [Data](#data). |

The R Markdown notebook in `notebooks/` demonstrates a simulated BMI response, a training/test split, regression, residual checks, and prediction metrics. `earlier-versions/` keeps an earlier version of one diagnostics script for reference.

## Diagnostic figures

The following figures are included in `images/` and illustrate example diagnostic output. They are visual aids, not universal templates for every dataset.

### `cars`: stopping distance and speed

![Four diagnostic plots for a linear model of stopping distance by speed](images/diagnostics_cars_speed_dist.png)

The default diagnostic panel helps inspect residual patterns, residual quantiles, variance changes, and potentially influential observations.

### `mtcars`: fuel economy and vehicle weight

![Residual diagnostics for a model of fuel economy by vehicle weight](images/diagnostics_mtcars_mpg_wt_panel.png)

![Residuals versus fitted values for the mtcars model](images/residuals_vs_fitted_mtcars.png)

![Normal Q-Q plot for the mtcars model](images/qq_plot_mtcars.png)

These plots are examples of how a diagnostic can reveal curvature or departures from a reference pattern that are not apparent from coefficient estimates alone.

### `Prestige`: occupational prestige

![Residuals versus fitted values for the Prestige model](images/prestige_residuals_vs_fitted.png)

![Residual histogram for the Prestige model](images/prestige_residual_histogram.png)

![Normal Q-Q plot for the Prestige model](images/prestige_qq_plot.png)

![Scale-location plot for the Prestige model](images/prestige_scale_location.png)

Together, the figures show several ways to inspect residual distribution and spread for a model with multiple predictors.

## Data

Most examples use datasets included with base R or the `car` package. The repository does not include large or externally sourced datasets.

The Boston housing exploration requires a local `BostonHousing.csv` file. That file is not included. Place a permitted copy in `data/` and update the input path in the corresponding script before running it. The original script contains a computer-specific absolute path, so it will not find the file on another machine without that adjustment.

See [`data/README.md`](data/README.md) for a brief note about data files.

## Requirements

- R 4.2 or newer is recommended.
- RStudio is optional; the scripts can also be run from an R console or terminal.
- The standalone scripts use packages listed in `install_packages.R`: `GGally`, `car`, `corrplot`, `ggplot2`, `lmtest`, and `magrittr`.
- Rendering the notebook requires `rmarkdown` and `knitr`.
- The notebook's `R2()` and `RMSE()` helpers are provided by the `caret` package; install it if those calls are not available in your R session.

The base datasets used in the examples do not require downloading separate data files. Optional or external data requirements are described above.

## Setup

1. Clone the repository and change into its directory:

   ```sh
   git clone https://github.com/Stephen-Austine/Linear-Regression-Fundamentals-Assumptions-Diagnostics-and-Case-Studies-in-R.git
   cd Linear-Regression-Fundamentals-Assumptions-Diagnostics-and-Case-Studies-in-R
   ```

2. Install the packages used by the standalone scripts:

   ```r
   source("install_packages.R")
   ```

3. If you intend to render the notebook, install its rendering and metric packages if needed:

   ```r
   install.packages(c("rmarkdown", "knitr", "caret"))
   ```

`install_packages.R` checks the installed R packages before installing missing entries. Package installation requires access to a configured CRAN mirror.

## Running the examples

### Run a standalone script

Start R with the repository as the working directory, then source a script:

```r
source("scripts/linear_model_minimal_example.R")
```

Use the same form for another script, for example:

```r
source("scripts/cars_regression_assumptions_full_analysis.R")
source("scripts/Prestige_regression_assumptions_vif.R")
```

Some scripts create plots in the active graphics device. In RStudio these appear in the Plots pane; in a non-interactive session you can open a graphics device or save a plot to a file.

### Render the notebook

From the repository root, render the R Markdown file:

```r
rmarkdown::render(list.files("notebooks", pattern = "\\.Rmd$", full.names = TRUE)[1])
```

The notebook generates random example data. For reproducible splits or output, set a fixed random seed before sampling and keep the seed unchanged between runs.

### Run the Boston housing exploration

1. Obtain a copy of the input CSV from an appropriate source and confirm that you may use it.
2. Place the file in `data/`.
3. Update the path used by the Boston housing script to point to `data/BostonHousing.csv`.
4. Install the plotting packages with `source("install_packages.R")`.
5. Run the script from the repository root.

The CSV is deliberately not included in this repository.

## Reproducibility and interpretation

- **Set seeds for randomized steps.** The notebook samples values and divides data into subsets. A fixed seed makes a run easier to reproduce, but does not make the simulated data representative of a real population.
- **Check the working directory.** Relative paths such as `data/BostonHousing.csv` are resolved relative to R's current working directory. Start R from the repository root or use `setwd()` deliberately.
- **Inspect the data before fitting.** Check variable types, missing values, unusual observations, and ranges. A formula that runs successfully can still be inappropriate for the data.
- **Treat diagnostics as evidence.** A residual plot may suggest a problem, but investigate possible explanations rather than applying a mechanical pass/fail rule.
- **Interpret tests in context.** Significance tests depend on their assumptions and on sample size. Report effect sizes and uncertainty where relevant.
- **Separate association from causation.** These examples fit observational relationships; regression alone does not establish causal effects.
- **Validate prediction claims.** Evaluate performance on data not used to fit or tune the model, and compare the result with a useful baseline.
- **Keep external inputs documented.** Record the source, location, and any transformations for data files that are not distributed with the code.

## Known limitations

- Some examples are intentionally small and introductory; they do not form a single production-ready analysis pipeline.
- The simulated BMI data are generated from simple random samples. Their fitted relationships and prediction metrics should not be interpreted as evidence about real BMI determinants.
- The Boston housing script has a machine-specific input path that must be changed before use on another computer.
- The notebooks and scripts may require packages beyond base R. See [Requirements](#requirements).
- The plotted diagnostics and statistical tests should be interpreted alongside subject-matter knowledge and the data collection process.

## Contributing

Suggestions, corrections, and improvements are welcome. When proposing a change, please:

1. Describe the example, interpretation, or reproducibility issue being addressed.
2. Keep changes focused on the relevant script or documentation.
3. Include the data source and any package requirements for new examples.
4. Avoid committing private data, credentials, or large files that are not necessary.
5. Verify that scripts still run and that updated documentation matches their behavior.

## Author

This project is authored and maintained by **Stephen Austine**.

- GitHub: [@Stephen-Austine](https://github.com/Stephen-Austine)
- Repository: [Linear Regression Fundamentals, Assumptions, Diagnostics, and Case Studies in R](https://github.com/Stephen-Austine/Linear-Regression-Fundamentals-Assumptions-Diagnostics-and-Case-Studies-in-R)

If you build on the examples, please include a link to this repository so others can find the original material.

## License

This project is released under the **MIT License**. See [`LICENSE`](LICENSE) for the complete license text.

You may use, copy, modify, merge, publish, distribute, sublicense, and sell copies of the software, subject to the terms in that license and inclusion of its copyright and permission notice.

Please consider starring the repository and referencing it when you reuse the code. This is a friendly request to support and credit the project; MIT does not make a star or repository link a condition of permission.

### MIT License

```text
MIT License

Copyright (c) 2026 Stephen Austine

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```
