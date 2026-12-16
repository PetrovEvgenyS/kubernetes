# Cert-manager

**Cert-manager** - контроллер для Kubernetes, который полностью автоматизирует выпуск, хранение и продление TLS/SSL-сертификатов.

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

## Проверка

```sh
kubectl get crd | grep cert-manager
```
