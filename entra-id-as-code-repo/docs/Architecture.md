# Architecture

This repository implements an Entra ID as Code landing zone focused on identity governance, Zero Trust, and controlled rollout.

## Core layers

1. Identity platform groups
2. Privileged identity groups
3. Break-glass exclusions
4. Administrative units
5. Workload identity app registrations
6. Conditional Access policies
7. CI/CD governance

## Deployment principle

Deploy low-risk identity objects first. Deploy Conditional Access in report-only mode. Enforce only after sign-in validation.
