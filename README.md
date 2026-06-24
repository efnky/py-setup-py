# py-setup-py 🔴

The only manifest is a classic **`setup.py`** (declaring flask) — there is **no**
`requirements.txt`, `pyproject.toml`, or `Pipfile`.

## Expected on deploy
**Likely DZBUILD000 — verify.** The language detector keys on
`requirements.txt` / `pyproject.toml` / `Pipfile`; `setup.py` is **not** in that
list. So despite being an obvious Python project, language detection may not fire
→ no buildable manifest recognised → DZBUILD000 (same class as `py-no-manifest`).

Verify whether the platform (or the underlying buildpack) recognises `setup.py`
anyway, or rejects it. The app itself is a valid Flask app. Do not add another
manifest — the lone `setup.py` is the test.

## Run
```bash
python -m venv .venv && . .venv/bin/activate
pip install flask==3.1.3 gunicorn==26.0.0   # or: pip install .
python main.py
```
