# Kubernetes: Gateway API (Gateway и HTTPRoute)

## Описание

В этом каталоге представлены примеры YAML-манифестов Gateway API для внешней точки входа (`Gateway`) и HTTP-маршрутизации (`HTTPRoute`).

## Структура

- **01-gateway.yaml** — `Gateway` с listener'ами HTTP (`:80`) и HTTPS (`:443`, TLS Terminate) и подробными комментариями.
- **02-httproute.yaml** — `HTTPRoute` с редиректом HTTP → HTTPS (301).
- **03-httproute.yaml** — основной `HTTPRoute`: HTTPS-трафик на Service `my-app:80`.

## Быстрый старт

1. Примените манифесты:

   ```sh
   kubectl apply -f 01-gateway.yaml
   kubectl apply -f 02-httproute.yaml
   kubectl apply -f 03-httproute.yaml
   ```

2. Проверьте ресурсы:

   ```sh
   kubectl get gateway,httproute -n my-app
   ```

3. Доступ к приложению: `https://app.example.com` (нужны GatewayClass `cilium`, namespace `my-app`, Secret `my-app-tls` и Service `my-app`).

Подробные пояснения по полям см. в комментариях внутри манифестов.
