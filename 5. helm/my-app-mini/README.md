# my-app-mini Helm Chart

Минимальный чарт по манифесту `ingress-v1-test.yaml`: Namespace, Deployment, Service, Ingress.

## Быстрый старт

```bash
helm install my-app-mini ./my-app-mini
```

## Структура

- `templates/app-namespace.yaml` — Namespace `dev-app-evgen`
- `templates/app-deployment.yaml` — Deployment
- `templates/app-service.yaml` — Service
- `templates/app-ingress.yaml` — Ingress
- `values.yaml` — значения по умолчанию

## Удаление

```bash
helm uninstall my-app-mini
```
