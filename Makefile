.PHONY: setup lint test run paper

setup:
\tpython -m venv env/.venv && . env/.venv/bin/pip install -r requirements.txt

run:
\t. env/.venv/bin/activate && python run_backtest.py

test:
\tpytest -q

paper:
\tcd paper && latexmk -pdf main.tex
