param(
  [Parameter(Position=0)]
  [ValidateSet("setup","backtest","cache","cache_etf","etf_single","etf_opt_single","etf_opt_rotation","etf_report","etf_deploy","etf_execute","etf_reconcile","backtest_indices","optimize_indices","replay_best","walkforward","simulate","pipeline","ui")]
  [string]$Task = "backtest"
)

$ErrorActionPreference = "Stop"
[void](chcp 65001)
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

function Ensure-Venv {
  if (-not (Test-Path ".venv")) {
    python -m venv .venv
  }
}

function Venv-Python {
  if (Test-Path ".venv\\Scripts\\python.exe") { return ".venv\\Scripts\\python.exe" }
  return "python"
}

if ($Task -eq "setup") {
  Ensure-Venv
  $py = Venv-Python
  & $py -m pip install --upgrade pip
  & $py -m pip install -r requirements.txt
  Write-Host "Setup OK. Next: .\\run.ps1 backtest"
  exit 0
}

if ($Task -eq "backtest") {
  Ensure-Venv
  $py = Venv-Python
  & $py -m src.backtest.run
  exit 0
}

if ($Task -eq "cache") {
  Ensure-Venv
  $py = Venv-Python
  & $py -c "from src.data.akshare_indices import cache_index_daily; [cache_index_daily(c) for c in ['000300','000852','000905']]"
  exit 0
}

if ($Task -eq "cache_etf") {
  Ensure-Venv
  $py = Venv-Python
  & $py -c "from src.data.akshare_etf import cache_etf_daily; [cache_etf_daily(s, start_date='20050101', adjust='qfq') for s in ['510300','510500','159915']]"
  exit 0
}

if ($Task -eq "etf_single") {
  Ensure-Venv
  $py = Venv-Python
  & $py -m src.backtest.etf_single
  exit 0
}

if ($Task -eq "etf_opt_single") {
  Ensure-Venv
  $py = Venv-Python
  & $py -m src.backtest.etf_walkforward_opt
  exit 0
}

if ($Task -eq "etf_opt_rotation") {
  Ensure-Venv
  $py = Venv-Python
  & $py -m src.backtest.etf_rotation_walkforward
  exit 0
}

if ($Task -eq "etf_report") {
  Ensure-Venv
  $py = Venv-Python
  & $py -m src.backtest.etf_report
  exit 0
}

if ($Task -eq "etf_deploy") {
  Ensure-Venv
  $py = Venv-Python
  & $py -m src.backtest.etf_deploy
  exit 0
}

if ($Task -eq "etf_execute") {
  Ensure-Venv
  $py = Venv-Python
  & $py -m src.realtime.etf_executor
  exit 0
}

if ($Task -eq "etf_reconcile") {
  Ensure-Venv
  $py = Venv-Python
  & $py -m src.realtime.etf_reconcile
  exit 0
}

if ($Task -eq "backtest_indices") {
  Ensure-Venv
  $py = Venv-Python
  & $py -m src.backtest.run_indices
  exit 0
}

if ($Task -eq "optimize_indices") {
  Ensure-Venv
  $py = Venv-Python
  & $py -m src.backtest.optimize_indices
  exit 0
}

if ($Task -eq "replay_best") {
  Ensure-Venv
  $py = Venv-Python
  & $py -m src.backtest.replay_best
  exit 0
}

if ($Task -eq "walkforward") {
  Ensure-Venv
  $py = Venv-Python
  & $py -m src.backtest.walkforward
  exit 0
}

if ($Task -eq "simulate") {
  Ensure-Venv
  $py = Venv-Python
  & $py -m src.realtime.sim_trader
  Write-Host "Sim OK. Journal: .\\outputs\\journal.sqlite3"
  exit 0
}

if ($Task -eq "pipeline") {
  Ensure-Venv
  $py = Venv-Python
  & $py -c "from src.data.akshare_indices import cache_index_daily; [cache_index_daily(c) for c in ['000300','000852','000905']]"
  & $py -m src.backtest.run_indices
  & $py -m src.backtest.optimize_indices
  & $py -m src.backtest.replay_best
  & $py -m src.backtest.explain_results
  Write-Host "Pipeline OK. Outputs are in .\\outputs\\"
  exit 0
}

if ($Task -eq "ui") {
  Ensure-Venv
  $py = Venv-Python
  & $py -m uvicorn src.ui.api:app --host 127.0.0.1 --port 8000
  exit 0
}

