# Kubernetes: Gateway API

Примеры `Gateway` и `HTTPRoute` (альтернатива Ingress).

## Структура

- **01-gateway.yaml** — Gateway: HTTP `:80` и HTTPS `:443` (TLS Terminate).
- **02-httproute.yaml** — HTTPRoute: HTTPS → Service `my-app:80`.
- **03-httproute.yaml** — HTTPRoute: HTTP → HTTPS (301).

## Быстрый старт

```sh
kubectl apply -f 01-gateway.yaml
kubectl apply -f 02-httproute.yaml
kubectl apply -f 03-httproute.yaml
```

Нужны: GatewayClass `cilium`, namespace `my-app`, Secret `my-app-tls`, Service `my-app`.
