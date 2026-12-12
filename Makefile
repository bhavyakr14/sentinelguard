.PHONY: data basic xgb extras all api dashboard test
PY=python

data:
	$(PY) -m src.data_generator

basic: data
	$(PY) -m src.train_basic

xgb: data
	$(PY) -m src.train_xgb

extras: xgb
	$(PY) -m src.anomaly
	$(PY) -m src.drift

all: data basic xgb extras

api:
	uvicorn app.api:app --host 0.0.0.0 --port 8000 --reload

dashboard:
	streamlit run app/dashboard.py

test:
	pytest -q
