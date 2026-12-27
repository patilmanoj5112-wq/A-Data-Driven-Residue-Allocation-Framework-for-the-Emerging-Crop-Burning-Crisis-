# AgriResilience — Crop Residue Allocation Decision Support

A complete local FastAPI + React decision-support application for Telangana and Andhra Pradesh.

## Local URLs

- Frontend: http://127.0.0.1:5173
- Backend/API: http://127.0.0.1:8000
- Interactive API docs: http://127.0.0.1:8000/docs

## Prerequisites

- Windows 11
- Python 3.11–3.14
- Node.js 20+
- npm

## Installation

```bat
setup.bat
```

Setup creates `.venv`, installs Python packages, installs frontend dependencies, retrains the model, and runs tests.

## Run

```bat
run_project.bat
```

Or start components separately:

```bat
run_backend.bat
run_frontend.bat
```

## Manual commands

```bat
cd crop_residue_allocation_system
.venv\Scripts\python.exe scripts\train_all.py
.venv\Scripts\python.exe -m uvicorn backend.app.main:app --host 127.0.0.1 --port 8000
cd frontend
npm run dev
.venv\Scripts\python.exe -m pytest tests -q
npm run build
```

## Implemented features

- Historical agricultural production explorer
- Chronological Random Forest crop-production prediction
- Baseline and Random Forest evaluation
- Published-parameter crop-residue calculations
- NASA FIRMS fire-observation analysis and map
- GOBARdhan public plant registry and map
- Haversine district-to-plant distance ranking
- Indicative allocation recommendations
- Responsive React dashboard
- REST API documentation
- Windows setup and startup scripts

## Data and model status

The application copies the retained original datasets into `data/raw/original`, preserves external GIS files and the public plant registry, and uses processed production and fire files. Cotton bale observations are excluded from tonnes-based ML and residue calculations.

Actual Random Forest metrics are stored in `data/processed/model_evaluation_metrics.csv` and `ml/reports/model_evaluation_report.md`.

## Honest limitations

- The ML model uses a limited historical tabular dataset and must not be presented as guaranteed forecasting.
- NASA FIRMS observations are thermal fire detections, not confirmed crop-burning incidents.
- Collection and surplus fractions are scenarios when supplied by the user; no unsupported published surplus factor is inferred.
- Public GOBARdhan capacities are not treated as residue intake capacity.
- Allocation is a distance-based indicative recommendation, not a transportation booking or plant acceptance.
