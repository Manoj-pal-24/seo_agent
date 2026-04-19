# 🚀 FIRST TIME SETUP GUIDE (For GitHub Clones)

> **⚠️ IMPORTANT:** This project requires an API key to run. The `.env` file is NOT included in the repository (it contains your secret keys). You must create it first.

## Why is `.env` Not in the Repository?

The `.env` file contains your secret API keys and should **NEVER** be committed to GitHub. It's in `.gitignore` for security.

## Quick Setup (3 minutes)

### Step 1️⃣: Get a Free API Key

1. Go to: **https://console.groq.com**
2. Click "Sign Up" (completely free)
3. Create your account
4. Go to API Keys section
5. Create a new API key
6. Copy the key (looks like: `gsk_XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX`)

### Step 2️⃣: Create `.env` File

#### Windows:
```bash
# Open PowerShell in the project folder
cd "c:\path\to\seo agent"

# Copy the example file
Copy-Item .env.example .env

# Open it with notepad
notepad .env
```

#### Mac/Linux:
```bash
cd ~/path/to/seo\ agent

# Copy the example file
cp .env.example .env

# Open it with nano or vim
nano .env
```

### Step 3️⃣: Edit `.env` File

Find this line:
```
GROQ_API_KEY=your_groq_api_key_here
```

Replace `your_groq_api_key_here` with your actual API key from Step 1.

**Example:**
```
GROQ_API_KEY=gsk_XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
PRIMARY_LLM=groq
GROQ_MODEL=mixtral-8x7b-32768
```

**Save the file.** (Ctrl+S on Windows, Cmd+S on Mac, Ctrl+X then Y on nano/Linux)

### Step 4️⃣: Run the Application

#### Windows:
```bash
# Run the batch file
run_all.bat

# OR in PowerShell
python run_all.py
```

#### Mac/Linux:
```bash
python run_all.py
```

### Step 5️⃣: Open in Browser

Wait 3-4 seconds for the servers to start, then go to:
```
http://localhost:8080
```

That's it! 🎉 You can now analyze websites.

---

## Troubleshooting

### Error: "ERROR: .env file not found!"
**Solution:** You skipped Step 2. Create the `.env` file now.

### Error: "GROQ_API_KEY not found"
**Solution:** You created `.env` but didn't add your API key. Edit it and add your key from Step 1.

### Error: "Connection refused" in browser
**Solution:** The backend isn't running. Make sure you:
1. Ran `run_all.py` successfully
2. Don't see any error messages in the terminal
3. Waited 3-4 seconds before opening the browser

### Error: "Invalid API key"
**Solution:** You added the wrong key. Get a new one from https://console.groq.com and update `.env`.

---

## Full Setup (Manual Steps)

If `run_all.py` doesn't work, try manual setup:

### Windows:
```bash
# 1. Create virtual environment
python -m venv venv

# 2. Activate it
venv\Scripts\activate

# 3. Install dependencies
pip install -r requirements.txt

# 4. Create .env (if you haven't already)
Copy-Item .env.example .env

# 5. Edit .env and add your API key
notepad .env

# 6. Terminal 1: Start backend
python backend/main.py

# 7. Terminal 2: Start frontend
python -m http.server 8080 --directory frontend

# 8. Open browser to http://localhost:8080
```

### Mac/Linux:
```bash
# 1. Create virtual environment
python3 -m venv venv

# 2. Activate it
source venv/bin/activate

# 3. Install dependencies
pip install -r requirements.txt

# 4. Create .env (if you haven't already)
cp .env.example .env

# 5. Edit .env and add your API key
nano .env

# 6. Terminal 1: Start backend
python backend/main.py

# 7. Terminal 2: Start frontend
python -m http.server 8080 --directory frontend

# 8. Open browser to http://localhost:8080
```

---

## What's Happening?

- **Backend** (http://127.0.0.1:8000): Python FastAPI server that handles SEO analysis
- **Frontend** (http://localhost:8080): Web interface where you enter URLs
- **API Key**: Needed to call the Groq LLM for intelligent analysis

## Next Steps

1. ✅ Read [QUICK_START.md](QUICK_START.md) for more features
2. ✅ See [README.md](README.md) for project details
3. ✅ Check [INTEGRATION_GUIDE.md](INTEGRATION_GUIDE.md) to extend the system

---

## Still Stuck?

1. Make sure `.env` file exists in the project root directory
2. Make sure `.env` has `GROQ_API_KEY=<your_actual_key>`
3. Make sure there are no spaces or quotes around the key
4. Try running `python backend/main.py` directly to see actual error messages
