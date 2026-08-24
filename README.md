# CI/CD Tools and Practices Final Project Template

## Project name
ci-cd-final-project

**Repository:** https://github.com/Vignesh-war-Reddy/ci-cd-final-project
## Overview
This project is the final assignment for the **Continuous Integration and Continuous Delivery (CI/CD)** course.
The goal is to build a complete CI/CD workflow for a Python microservice that provides a RESTful API for managing counters.

The project demonstrates how to:
- automate code quality checks with **GitHub Actions**
- automate testing with **nose**
- create **Tekton tasks** for CI/CD in OpenShift
- create an **OpenShift Pipeline** for linting, testing, building, and deploying the application
- deploy the application to an OpenShift cluster

## Application
Flask **Hit Counter Service** — REST API with endpoints:
- `GET /health` — health check
- `GET /counters` — list counters
- `POST /counters/<name>` — create counter
- `GET /counters/<name>` — read counter
- `PUT /counters/<name>` — increment counter
- `DELETE /counters/<name>` — delete counter

## Project structure

```text
.
├── .github/workflows/workflow.yml   # GitHub Actions CI
├── .tekton/tasks.yml                # Tekton cleanup + nose tasks
├── .tekton/pipeline.yaml            # OpenShift cd-pipeline
├── .tekton/pvc.yaml                 # PersistentVolumeClaim
├── service/                         # Flask application
├── tests/                           # nose unit tests
├── requirements.txt
├── Dockerfile
└── README.md
```

## Local quick start (Windows)

```bat
cd ci-cd-final-project
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
flake8 service --count --max-complexity=10 --max-line-length=127 --statistics
nosetests -v --with-spec --spec-color --with-coverage --cover-package=service
python -m flask --app service run --port 8000
```

## OpenShift (Skills Network lab)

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
