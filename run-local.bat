@echo off
cd /d "%~dp0"
echo === CI/CD Final Project - Local CI Run ===
if not exist venv (
  python -m venv venv
)
call venv\Scripts\activate
pip install -r requirements.txt -q
echo.
echo --- Lint with flake8 ---
flake8 service --count --select=E9,F63,F7,F82 --show-source --statistics
flake8 service --count --max-complexity=10 --max-line-length=127 --statistics
echo.
echo --- Run unit tests with nose ---
nosetests -v --with-spec --spec-color --with-coverage --cover-package=service
echo.
echo === Done. Output saved to submission\github-actions-output.txt ===
pause
