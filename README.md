# 🤗 Hugging Face Model App

Full-stack app to select Hugging Face models and run inference. Includes a **Hugging Face Space** for deployment and a **local web app** with frontend + backend.

## Setup

### 1. Create Hugging Face Account

1. Go to [huggingface.co/join](https://huggingface.co/join)
2. Sign up (free)

### 2. Get Your API Key

1. Go to [huggingface.co/settings/tokens](https://huggingface.co/settings/tokens)
2. Click **New token**
3. Name it (e.g. "My App"), select **Read** permission
4. Copy the token

### 3. Configure API Key

```bash
# Copy the example and add your key
copy .env.example .env

# Edit .env and set:
# HF_API_KEY=hf_your_token_here
```

### 4. Install Backend Dependencies

```bash
cd backend
pip install -r requirements.txt
```

### 5. Run the App

```bash
# From the project root (c:\cursor)
cd c:\cursor
python backend\app.py
```

Open [http://localhost:5000](http://localhost:5000) in your browser.

---

## Deploy Your Space on Hugging Face

The `hf-space/` folder contains a Gradio app you can deploy as a Space.

### Steps

1. Go to [huggingface.co/spaces](https://huggingface.co/spaces)
2. Click **Create new Space**
3. Name it (e.g. `my-model-playground`)
4. Select **Gradio** as SDK
5. Upload the contents of `hf-space/` or push via Git
6. HF will build and deploy automatically
7. Your Space will be live at `https://huggingface.co/spaces/YOUR_USERNAME/YOUR_SPACE_NAME`

---

## Project Structure

```
c:\cursor\
├── backend/
│   ├── app.py          # Flask API (HF Inference API)
│   └── requirements.txt
├── frontend/
│   └── index.html      # Web UI
├── hf-space/
│   ├── app.py          # Gradio app for HF Spaces
│   ├── requirements.txt
│   └── README.md
├── .env.example
└── README.md
```

## Supported Models

- **Text Generation**: GPT-2, DistilGPT-2, FLAN-T5, DialoGPT
- **Sentiment Analysis**: DistilBERT
- **Summarization**: BART
- **Text-to-Text**: FLAN-T5 Base

---

## Troubleshooting

- **"API key not set"** – Add `HF_API_KEY` to `.env` in the project root
- **"Backend not running"** – Start with `python backend\app.py`
- **Cold start on HF** – Some models may load slowly the first time; wait a minute and retry
