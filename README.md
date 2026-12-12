# SentinelGuard - Real-Time Banking Fraud Intelligence & Explainable Risk Scoring

End-to-end fraud detection platform: synthetic data -> imbalance handling -> XGBoost + SHAP ->
cost-sensitive threshold -> FastAPI (<100 ms) -> Streamlit analyst dashboard -> Docker ->
AWS Lambda -> Prometheus/Grafana monitoring + drift detection.

## Targets
| Metric | Target |
|---|---|
| Fraud recall | > 80% |
| False positive rate | < 5% |
| Inference latency | < 100 ms |

## Quick start
```bash
python -m venv .venv && source .venv/bin/activate     # Windows: .venv\Scripts\activate
pip install -r requirements.txt
make all            # generate data -> basic models -> xgboost -> extras
make api            # http://localhost:8000/docs
make dashboard      # http://localhost:8501
```
No `make`? Run the commands in the `Makefile` by hand (they are plain `python -m ...`).

## Roadmap (matches the project brief)
| Level | Weeks | Module |
|---|---|---|
| Basic | 1-2 | `src/train_basic.py` (LogReg + Random Forest + SMOTE), `app/dashboard.py` |
| Intermediate | 3 | `src/train_xgb.py` (Optuna), `src/explain.py` (SHAP), `app/api.py`, `src/threshold.py` |
| Advanced | 4 | `src/anomaly.py` (IsolationForest + autoencoder), `src/gnn.py` (PyG), `src/drift.py`, `deploy/`, dashboard alerts |
| SOTA | stretch | `src/online_learning.py` (River), `sota/federated_sim.py`, `sota/vlm_cheque.py`, `sota/multi_agent.py` |

## Layout
```
app/        FastAPI service + Streamlit dashboard
src/        data generation, features, training, SHAP, thresholds, anomaly, GNN, drift, online learning
sota/       federated learning sim, Bedrock VLM cheque check, multi-agent router
deploy/     Lambda handler, SAM template, Dockerfile.lambda
monitoring/ Prometheus + Grafana config
tests/      pytest suite
docs/       resources and architecture notes
```

## Docker
```bash
docker compose up --build   # api :8000, dashboard :8501, prometheus :9090, grafana :3000
```
(Train first so `models/` exists - it is mounted into the containers.)

## Compliance notes
Every decision returns top SHAP reason codes (PSD2 / audit trail). Do not log card numbers
(PCI DSS); this project only uses synthetic, non-PII features.
