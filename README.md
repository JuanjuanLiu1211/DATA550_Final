# Heart Disease Analysis

This report checks missing values, summarizes patient characteristics by heart disease status, and compares maximum heart rate between patients with and without heart disease.

## Generate the report

Run the following commands in the Terminal from the project directory:

```bash
make install
make
```

`make install` restores the R package environment recorded in `renv.lock`.
`make` generates `Final.html`.

## Table and figure code

- `R/make_table.R` creates the missing-value table and the patient-characteristics table.
- `R/make_figure.R` creates the maximum-heart-rate boxplot.

## Build the Docker image

From the project root (the directory containing the Dockerfile), run:

```bash
docker build --platform linux/amd64 -t shihanliu1211/data550-final-report:latest .
```

The image is also available on [DockerHub](https://hub.docker.com/r/shihanliu1211/data550-final-report).

## Generate the report with Docker

Start Docker and run the following command from the project root on macOS or Linux:

```bash
make docker-report
```

You can run this command directly without building the image first. Docker pulls the image from DockerHub if it is missing locally. The Makefile creates a local `report/` directory and mounts it at `/report` inside the container. When the command finishes, open `report/Final.html` to view the heart disease analysis.

On Windows (Git Bash), run `make docker-report-windows` instead of `make docker-report`.
