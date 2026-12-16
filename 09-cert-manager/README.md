# Cert-manager

**Cert-manager** — контроллер для Kubernetes, который полностью автоматизирует выпуск, хранение и продление TLS/SSL-сертификатов.

## Описание

При установке cert-manager добавляет в кластер Kubernetes 6 основных Custom Resource Definitions (CRD), разделённых на две API-группы: `cert-manager.io` и `acme.cert-manager.io`.

## CRD: группа `cert-manager.io`

Основные ресурсы для настройки центров сертификации и управления жизненным циклом сертификатов:

- **Certificate** (`certificates.cert-manager.io`) — основной ресурс пользователя. Описывает желаемый X.509-сертификат (доменные имена, срок действия, когда обновлять) и указывает, в какой Secret сохранить готовый сертификат и приватный ключ.
- **Issuer** (`issuers.cert-manager.io`) — описывает центр сертификации (Let's Encrypt, HashiCorp Vault, SelfSigned, CA и др.), который умеет подписывать запросы на сертификаты. Действует только в рамках одного Namespace.
- **ClusterIssuer** (`clusterissuers.cert-manager.io`) — аналог Issuer, но на уровне всего кластера (Cluster-scoped). Позволяет выпускать сертификаты для объектов из любых Namespace.
- **CertificateRequest** (`certificaterequests.cert-manager.io`) — низкоуровневый ресурс: запрос на подпись сертификата (CSR). Обычно создаётся автоматически контроллером на основе Certificate, но может создаваться и вручную.

## CRD: группа `acme.cert-manager.io`

Ресурсы для протокола ACME / Let's Encrypt. Создаются и управляются самим cert-manager при выпуске сертификатов через ACME:

- **Order** (`orders.acme.cert-manager.io`) — заказ на выпуск сертификата у ACME-сервера (например, Let's Encrypt). Отслеживает статус выполнения заказа.
- **Challenge** (`challenges.acme.cert-manager.io`) — конкретная проверка владения доменом (HTTP-01 или DNS-01), которую нужно пройти для выполнения Order.

## Структура

- **01-issuer-selfsigned.yaml** — `Issuer` типа SelfSigned (для тестов/локально) с подробными комментариями.
- **02-certificate.yaml** — `Certificate` для `app.example.com`, Secret `my-app-tls` (совместимо с `08-gateway`).
- **03-clusterissuer-letsencrypt.yaml** — три `ClusterIssuer` Let's Encrypt Staging: HTTP-01, DNS-01 (Cloudflare) и DNS-01 (webhook).

## Быстрый старт

1. Убедитесь, что cert-manager установлен, и проверьте CRD:

   ```sh
   kubectl get crd | grep cert-manager
   ```

2. Примените SelfSigned Issuer и Certificate:

   ```sh
   kubectl create namespace my-app --dry-run=client -o yaml | kubectl apply -f -
   kubectl apply -f 01-issuer-selfsigned.yaml
   kubectl apply -f 02-certificate.yaml
   ```

3. Проверьте ресурсы:

   ```sh
   kubectl get issuer,certificate,secret -n my-app
   ```

4. Для ACME (Let's Encrypt Staging) примените ClusterIssuer:

   ```sh
   kubectl apply -f 03-clusterissuer-letsencrypt.yaml
   ```

   В `Certificate` замените `issuerRef` на `name: letsencrypt-staging`, `kind: ClusterIssuer`.

Подробные пояснения по полям см. в комментариях внутри манифестов.
