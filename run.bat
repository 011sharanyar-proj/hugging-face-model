@echo off
echo Hugging Face Model App
cd /d "%~dp0"

if not exist .env (
    copy .env.example .env
    echo Created .env - Add your HF_API_KEY from https://huggingface.co/settings/tokens
)

pip install -r backend\requirements.txt -q
echo.
echo Starting server... Open in browser: http://127.0.0.1:5000
echo.
python backend\app.py

pause
