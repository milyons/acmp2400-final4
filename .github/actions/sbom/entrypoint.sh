#!/bin/sh

echo "Generating SBOM with Syft..."
syft /github/workspace -o json > sbom.json

echo "Scanning SBOM for Critical Vulnerabilities with Trivy..."
trivy sbom sbom.json --severity CRITICAL --exit-code 1