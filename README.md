# DATA311_Project3

Predicting tree dry biomass (`TT_DW_CRM`, lb) from diameter (`DO_BH`, in), height (`HT_TOT`, ft) and species (`SPCD`).

## Layout
```
DATA311_Project3/
├── README.md
├── presentation.qmd
├── custom.scss
├── presentation.html
├── data/
│   ├── biomass_model_dataset.csv
│   ├── training_set.csv
│   ├── selection_set.csv
│   ├── calibration_set.csv
│   └── assessment_set.csv
└── notebooks/
    ├── data_and_split.ipynb
    ├── Ryan_Linear_Regression.ipynb
    ├── Justin_Linear_Regression.ipynb
    ├── Katayoon_KNN.ipynb
    ├── Joey_KNN.ipynb
    ├── model_comparison.ipynb
    ├── prediction_intervals.ipynb
    ├── final_results.ipynb
    ├── run_best_model.ipynb
    └── saved_models.zip
```

## Using the model

Best model: Ryan's log-log linear regression with species. Run the first cell of `notebooks/final_results.ipynb`, then:

```python
new = pd.DataFrame({"DO_BH": [10.8], "HT_TOT": [75.4], "SPCD": [110]})
predict_assessment(new)   # predicted biomass in lb
```

## Prediction intervals (95% CQR)

After running `final_results.ipynb`:

```python
X = add_terms(new)
lower = np.exp(model_lo.predict(X) - q_hat)
upper = np.exp(model_hi.predict(X) + q_hat)
```
