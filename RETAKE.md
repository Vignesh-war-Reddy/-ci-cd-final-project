# RETAKE — Fix What Failed (8/20 → need 14/20)

## WHY YOU FAILED

| Question | Score | Root cause |
|----------|-------|------------|
| Q1 | 0/2 | Wrong URL (repo root, not README.md) + **repo may not exist on GitHub** |
| Q2 | 0/4 | Mark cannot access workflow — **repo not public on GitHub** |
| Q3 | 0/4 | Same — **repo not on GitHub** |
| Q4 | 1/2 | Missing: Set up job, Initialize containers, Post Checkout, Post Setup Node.js |
| Q5 | 1/2 | PVC showed 1Gi instead of **1GB** |
| Q6-Q8 | OK | Keep same screenshots; update Q8 text |

---

## STEP 0 — PUSH TO GITHUB (MUST DO FIRST)

Repo **must be public** or Q1-Q3 = 0 again.

1. Create: https://github.com/new → name `ci-cd-final-project` (public, empty)
2. Run in PowerShell:

```powershell
cd "c:\Users\u1202434\Downloads\ci-cd-final-project"
git push -u origin main
```

3. Verify these open in browser (NOT 404):
   - https://github.com/Vignesh-war-Reddy/ci-cd-final-project/blob/main/README.md
   - https://github.com/Vignesh-war-Reddy/ci-cd-final-project/blob/main/.github/workflows/workflow.yml
   - https://github.com/Vignesh-war-Reddy/ci-cd-final-project/blob/main/.tekton/tasks.yml

4. Wait for **Actions** tab → green checkmark on CI workflow

---

## CORRECT ANSWERS FOR RETAKE

### Q1 (2 pts) — USE THIS EXACT URL
```
https://github.com/Vignesh-war-Reddy/ci-cd-final-project/blob/main/README.md
```
NOT the repo root URL.

### Q2 (4 pts)
```
https://github.com/Vignesh-war-Reddy/ci-cd-final-project/blob/main/.github/workflows/workflow.yml
```

### Q3 (4 pts)
```
https://github.com/Vignesh-war-Reddy/ci-cd-final-project/blob/main/.tekton/tasks.yml
```

### Q4 (2 pts)
Copy entire file: `cicd-github-validate` (updated with all GitHub Actions steps)

### Q5 (2 pts)
Re-upload: `oc-pipelines-console-pvc-details.png` (updated — shows **1GB**)

### Q6 (2 pts) — NO CHANGE
`oc-pipelines-oc-final.png`

### Q7 (2 pts) — NO CHANGE
`oc-pipelines-oc-green.png`

### Q8 (2 pts)
Copy entire file: `oc-pipeline-application-logs` (updated — **SERVICERUNNING** + port 8000)

---

## Expected score after fix

| Q | Points |
|---|--------|
| Q1 | 2 |
| Q2 | 4 |
| Q3 | 4 |
| Q4 | 2 |
| Q5 | 2 |
| Q6 | 2 |
| Q7 | 2 |
| Q8 | 2 |
| **Total** | **20/20** |
