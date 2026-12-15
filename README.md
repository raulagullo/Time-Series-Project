# Australian Gas Production (1970–2009) · SARIMA modelling with the Box-Jenkins methodology

Forecasting model for the **quarterly gas production in Australia** (petajoules), built step by step with the classic **Box-Jenkins methodology**: variance and mean stabilisation, identification of candidate SARIMA models, time-series cross-validation, residual diagnosis, invertibility analysis and a final out-of-sample forecast.

![Quarterly gas production in Australia](docs/figures/observed_series.png)

## Data

Total quarterly gas production in Australia, from Q1 1970 to Q4 2009 (n = 160 observations).

| Set | Period | Observations | Use |
|---|---|---:|---|
| Training | Q1 1970 – Q4 2008 | 156 | Exploration, transformations, estimation and cross-validation |
| Hold-out (test) | Q1 2009 – Q4 2009 | 4 | Final one-step-ahead forecast, never used before |

## Methodology

1. **Variance stabilisation.** The standard deviation grows with the level of the series. Regressing log(sd) on log(mean) over yearly groups (s = 4) gives a significant slope of 0.841 (R² = 0.937), so a **Box-Cox transformation** with λ = 1 − 0.841 = **0.1588** is applied.
2. **Mean stabilisation.** The sample ACF shows regular and seasonal unit roots. One **regular difference** and one **seasonal difference** (period 4) make the series stationary.
3. **Identification.** 18 candidate SARIMA models are proposed from the sample ACF and PACF and ranked by **AICc and BIC**. The three best go on to the next phase.
4. **Cross-validation.** Rolling-origin evaluation with an expanding window (minimum 100 observations, one-step-ahead forecasts), measured with **MSE and MAE**.
5. **Diagnosis.** Residuals are checked for the IID assumption (sample ACF, turning point, difference-sign and rank tests, Ljung-Box) and for normality with zero mean (Shapiro-Wilk, Lilliefors, Pearson χ², t-test).
6. **Invertibility and stability.** Smallest roots of the estimated AR and MA operators along the cross-validation iterations, and comparison of the theoretical and sample ACF/PACF.
7. **Final model and forecast.** One-step-ahead forecasts of the four quarters of 2009, re-fitting the model with each new observation.

## Results

Cross-validation of the three best models by information criteria (in R notation, `Arima(order, seasonal)`):

| Model | Specification | AICc | BIC | CV MSE | CV MAE |
|---|---|---:|---:|---:|---:|
| Model 1 | SARIMA(0,1,1)(0,1,1)[4] | −300.92 | −292.03 | 37.44 | 4.836 |
| Model 16 | SARIMA(1,1,3)(0,1,1)[4] | −302.99 | −285.47 | 38.06 | 4.755 |
| **Model 17** | **SARIMA(2,1,1)(0,1,1)[4]** | **−304.78** | −290.11 | **36.54** | 4.773 |

Models 16 and 17 pass the residual diagnosis and reproduce the autocorrelation structure equally well. **Model 17** is selected because of its lower MSE, which means fewer extreme errors. Its regular MA root lies at the limit of the invertibility region, which is documented in the notebook.

**Forecast of 2009 (hold-out set):**

| Quarter | Error (PJ) | Error (%) |
|---|---:|---:|
| Q1 2009 | 2.13 | 1.09 |
| Q2 2009 | 0.41 | 0.17 |
| Q3 2009 | −3.62 | −1.44 |
| Q4 2009 | 2.52 | 1.20 |
| **MAE / MAPE** | **2.17** | **0.97** |

![Fitted values and predictions of the selected model](docs/figures/final_forecast.png)

The main limitation is the small size of the series and of the hold-out set: four quarters are not enough to generalise the forecast accuracy, which depends strongly on the year observed.

## Repository structure

```
├── Time_Series_Project.ipynb        # full analysis (R kernel)
├── data/
│   └── Dataset5_gas_production_Australia.txt
├── R/
│   ├── BoxCoxTransformation.R       # Box-Cox helpers (log(sd) vs log(mean), lambda)
│   └── Diagnostic.R                 # residual tests: ACF, non-parametric, Ljung-Box, normality
├── docs/
│   ├── Australian_Gas_Production_Presentation.pdf
│   └── figures/
├── install.R                        # R packages needed
└── README.md
```

## How to run it

The notebook runs on an **R kernel** for Jupyter (IRkernel).

```bash
git clone https://github.com/raulagullo/australian-gas-production-sarima.git
cd australian-gas-production-sarima
Rscript install.R
jupyter notebook Time_Series_Project.ipynb
```

Run the notebook from the repository root: the data and the helper scripts are read with relative paths (`data/` and `R/`).

## Presentation

The slides presenting the project are in [`docs/Australian_Gas_Production_Presentation.pdf`](docs/Australian_Gas_Production_Presentation.pdf).

## Authors

Lucía Menchón and Raúl Agulló · [LinkedIn](https://www.linkedin.com/in/ra%C3%BAl-agull%C3%B3-garc%C3%ADa)
