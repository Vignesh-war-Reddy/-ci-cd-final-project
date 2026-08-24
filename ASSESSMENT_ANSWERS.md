# Coursera Final Project — Copy-Paste Answers

Replace `YOUR_USERNAME` with your GitHub username after you push the repo.

---

## Q1 — README URL (2 pts)

```
https://github.com/YOUR_USERNAME/ci-cd-final-project/blob/main/README.md
```

Must contain **Project name: ci-cd-final-project** at the top of README.

---

## Q2 — GitHub Actions workflow URL (4 pts)

```
https://github.com/YOUR_USERNAME/ci-cd-final-project/blob/main/.github/workflows/workflow.yml
```

Required steps in the file:
- `Lint with flake8`
- `Run unit tests with nose`

---

## Q3 — Tekton tasks URL (4 pts)

```
https://github.com/YOUR_USERNAME/ci-cd-final-project/blob/main/.tekton/tasks.yml
```

Required tasks in the file:
- `cleanup`
- `nose`

---

## Q4 — PVC screenshot (2 pts)

**File to upload:** `oc-pipelines-console-pvc-details.png`

**How to capture (Skills Network OpenShift Console):**
1. Open OpenShift Web Console
2. Go to **Storage → PersistentVolumeClaims**
3. Click **pipelinerun-pvc**
4. Screenshot showing: Name, Status **Bound**, Capacity **1Gi**, Access Mode **RWO**

**Or run in lab terminal first:**
```bash
oc apply -f .tekton/pvc.yaml
oc get pvc pipelinerun-pvc
oc describe pvc pipelinerun-pvc
```

---

## Q5 — GitHub Actions successful run TEXT (2 pts)

Paste contents of `submission/github-actions-output.txt` after your workflow passes on GitHub.

Or copy from: GitHub → Actions → latest green run → build job → full log.

---

## Q6 — Pipeline details screenshot (2 pts)

**File to upload:** `oc-pipelines-oc-final.png`

**How to capture:**
- OpenShift Console → **Pipelines** → click **cd-pipeline**
- Screenshot showing pipeline name and tasks: init, clone, lint, tests, build, deploy

**Or terminal:**
```bash
oc describe pipeline cd-pipeline
```

---

## Q7 — Successful pipeline run screenshot (2 pts)

**File to upload:** `oc-pipelines-oc-green.png`

**Run pipeline in Skills Network lab:**
```bash
tkn hub install task git-clone
tkn hub install task flake8
tkn hub install task buildah
oc apply -f .tekton/pvc.yaml
oc apply -f .tekton/tasks.yml
oc apply -f .tekton/pipeline.yaml

tkn pipeline start cd-pipeline \
  -p repo-url="https://github.com/YOUR_USERNAME/ci-cd-final-project.git" \
  -p branch=main \
  -p build-image=image-registry.openshift-image-registry.svc:5000/$SN_ICR_NAMESPACE/tekton-lab:latest \
  -w name=pipeline-workspace,claimName=pipelinerun-pvc \
  --showlog
```

Screenshot when PipelineRun status = **Succeeded** (all green checkmarks).

---

## Q8 — OpenShift application logs TEXT (2 pts)

Paste contents of `submission/openshift-app-logs.txt` after deploy.

**Get logs in lab:**
```bash
oc get pods
oc logs deployment/hitcounter
```

---

## Push to GitHub (do this first!)

```bash
cd c:\Users\u1202434\Downloads\ci-cd-final-project
git init
git add .
git commit -m "CI/CD final project - GitHub Actions and Tekton tasks"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/ci-cd-final-project.git
git push -u origin main
```

Then open GitHub → **Actions** tab and wait for the green workflow (runs on python:3.9).

---

## Local run (optional — needs Python 3.9)

This project uses `nose` which requires Python ≤3.11. Your machine has Python 3.13.
Use **GitHub Actions** or the **Skills Network Cloud IDE** (Python 3.9) to run tests.

In Skills Network IDE:
```bash
pip install -r requirements.txt
flake8 service --count --max-complexity=10 --max-line-length=127 --statistics
nosetests -v --with-spec --spec-color --with-coverage --cover-package=service
```
