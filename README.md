# Skill Intel – Career Intelligence System

An AI-powered career guidance web application for college students built as a **final-year B.Sc. Information Technology** academic project.

Skill Intel analyzes a student's academic marks/CGPA, programming languages, technical & soft skills, certifications, internships, projects, hobbies, interests, extracurricular activities (NCC, NSS, sports, volunteering, leadership, events), and achievements using a **real scikit-learn Machine Learning model** connected via a **Python Flask REST API** and **SQLite database**.

---

## Key Modules (All Connected End-to-End)

1. **Landing Page** — Modern dark navy/black + cyan/blue theme with animated neural canvas, live ML benchmark stats, features, workflow, student benefits, and quick demo access.
2. **Student Registration & Login** — Secure session authentication with hashed passwords (`werkzeug.security`), college/degree/department/graduation year fields, plus a one-click pre-seeded demo student account (`arjun.it@skillintel.edu` / `Demo@2026`).
3. **Student Profile Builder** — Multi-tab profile editor saved to SQLite covering academics, chip-selectable programming & technical skills, dynamic projects/certifications/internships/achievements, domain interest sliders, soft skill self-ratings, and extracurricular participation levels.
4. **Career Intelligence Dashboard** — Offline-safe crisp SVG charts showing Career Readiness Score, Technical Skill Score, Soft Skill Score, Academic Score, AI Match %, top-7 career probability bars, 6-pillar Competency Radar, and saved SQLite progress trend sparkline.
5. **AI Career Prediction (Explainable ML)** — Real `predict_proba()` inference across 7 IT career tracks (*Software Developer, Data Analyst, UI/UX Designer, AI/ML Engineer, Cybersecurity Analyst, Business Analyst, Cloud Engineer*) with feature alignment bars, explainable reasons, matched vs missing skills, improvement suggestions, and a **Model Transparency Modal** (comparison table, feature importances & 7×7 confusion matrix).
6. **Skill Gap Analysis** — Weighted comparison (Core 2×, Preferred 1×) computing exact skill gap %, priority skills, and dynamically matched online courses for the student's actual missing skills.
7. **Extracurricular Intelligence** — Transparent scoring matrix translating NCC, NSS, sports, volunteering, leadership, hackathons, and achievements into 7 employability traits (*Leadership, Teamwork, Time Management, Adaptability, Problem-Solving, Communication, Decision-Making*) plus HR-ready resume bullets.
8. **Personalized 8-Stage Career Roadmap** — Covers Beginner, Intermediate, Advanced skills, Certifications, Projects, Internship Preparation, Resume Preparation & Interview Readiness with interactive checkboxes persisted to SQLite.
9. **Resume & Career Report (PDF Download)** — Print-ready preview and server-side **ReportLab** multi-page PDF download (`GET /api/report/pdf`).

---

## Folder Structure

```text
skill-intel/
├── app.py                   # Flask server, REST API routes, auth, PDF endpoint
├── database.py              # SQLite schema initialization, helpers & demo seed
├── pdf_report.py            # ReportLab professional multi-page PDF generator
├── requirements.txt         # Python dependencies
├── run.bat                  # One-click Windows launcher
├── ml/
│   ├── __init__.py
│   ├── career_knowledge.py  # 7 career tracks, skill catalog, courses, roadmaps, trait matrix
│   ├── generate_dataset.py  # Generates 1,750-row labeled student profile dataset (CSV)
│   ├── dataset.csv          # Training dataset for academic review
│   ├── train_model.py       # Benchmarks Random Forest, Gradient Boosting & Logistic Regression
│   ├── model_metrics.json   # Saved cross-validation metrics & confusion matrix
│   ├── model_artifact.joblib# Persisted best scikit-learn pipeline
│   └── predictor.py         # Real-time inference, XAI, skill gap & roadmap engine
├── templates/
│   └── index.html           # Complete responsive application shell
├── static/
│   ├── css/styles.css       # Dark navy/obsidian + cyan/blue responsive design system
│   ├── img/favicon.svg      # Skill Intel geometric logo mark
│   └── js/
│       ├── api.js           # REST API client & toast notifications
│       ├── dashboard.js     # Offline SVG charts & dashboard view
│       ├── profile.js       # Student profile builder
│       ├── modules.js       # Prediction, Skill Gap, Extracurricular, Roadmap, Report, Modal
│       └── app.js           # Auth, routing, neural canvas & state controller
└── data/
    └── skill_intel.db       # Auto-created SQLite database on first launch
```

---

## How to Run Locally (Windows)

### Option A — Quick Start (Using pre-built `.venv`)
Double-click **`run.bat`**, or run in PowerShell:

```powershell
cd "c:\Users\ELCOT\Downloads\pavithra portfolio\skill-intel"
.\.venv\Scripts\python.exe app.py
```

Then open **http://127.0.0.1:5000** in your browser.

### Option B — Fresh Setup on Another Machine
```bash
python -m venv .venv
# Windows:
.venv\Scripts\activate
# macOS / Linux:
source .venv/bin/activate

pip install -r requirements.txt
python ml/generate_dataset.py
python ml/train_model.py
python app.py
```

---

## Demo Account (For Quick Viva / Review)
- **Email:** `arjun.it@skillintel.edu`
- **Password:** `Demo@2026`
- Or simply click **Try Demo Account** on the landing page!

---

## REST API Endpoints

| Method | Endpoint | Purpose |
|--------|----------|---------|
| `GET` | `/api/public/model-info` | Public ML metrics, classifier comparison & confusion matrix |
| `GET` | `/api/catalog` | Skills catalog, traits, interests & extracurricular definitions |
| `POST` | `/api/auth/register` | Create student account + initial SQLite profile & baseline analysis |
| `POST` | `/api/auth/login` | Authenticate student session |
| `POST` | `/api/auth/demo` | Sign into pre-seeded demo student account |
| `POST` | `/api/auth/logout` | Clear session |
| `GET` / `PUT` | `/api/profile` | Read or update student profile (optionally runs ML immediately) |
| `GET` | `/api/analysis/latest` | Fetch latest analysis, profile, roadmap progress & run history |
| `POST` | `/api/analyze` | Re-run scikit-learn career prediction & store snapshot in SQLite |
| `PUT` | `/api/roadmap/progress` | Save completed 8-stage roadmap milestone checkboxes |
| `GET` | `/api/report/pdf` | Generate & download live ReportLab PDF career report |
