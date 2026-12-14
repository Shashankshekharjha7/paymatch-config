# paymatch-config

All settings and deployment files for PayMatch. The code lives in `paymatch`; clone both side by side.

- `paymatch` answers: how is it built?
- `paymatch-config` answers: how and where does it run?

## Where things go

Folders are added in the phase that needs them.

| Path | Holds | Added in |
| --- | --- | --- |
| `services/shared/` | Settings for every service | Phase 1 |
| `services/<service-name>/` | Settings for one service | Phase 1 |
| `platform/` | Docker Compose, Postgres and MQ setup; later Prometheus and Grafana | Phase 1 |
| `k8s/base/`, `k8s/overlays/dev/` | Kubernetes files | Phase 2 |
| `Jenkinsfile` | Deployment pipeline | Phase 3 |

## File names

| File | Used when |
| --- | --- |
| `application.yml` | Always |
| `application-local.yml` | Running from the IDE (`local` profile) |
| `application-dev.yml` | Running on the kind cluster (`dev` profile) |

A service reads `services/shared/` first, then its own folder, so its own value wins.

## Secrets

Never commit a password or token. Locally they go in `.env`, which Git ignores. On the cluster they come from Jenkins credentials.
