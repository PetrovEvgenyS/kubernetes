# PV, PVC и StorageClass

k3s, StorageClass `local-path` (dynamic provisioner). PV создаётся сам по PVC.

- **01-configmap.yaml** — nginx: `/` → hostname, `/files` → WebDAV в `/data`
- **02-pvc.yaml** — 1Gi, `ReadWriteOnce`
- **03-deployment.yaml** — ConfigMap + PVC
- **04-service-and-ingress.yaml** — ClusterIP + Ingress `app.lan`

PVC может быть `Pending`, пока не стартует Pod (`WaitForFirstConsumer`).

## Запуск

```sh
kubectl get storageclass
kubectl apply -f .
kubectl get pvc,pv,pod,svc,ing

curl http://app.lan
curl http://app.lan/files/
curl -T 01-configmap.yaml http://app.lan/files/01-configmap.yaml
curl http://app.lan/files/01-configmap.yaml
```

Проверка, что данные не в Pod, а на volume:

```sh
kubectl delete pod -l app=fileshare
kubectl get pod -l app=fileshare -w
curl http://app.lan/files/
```

Где лежит том на ноде:

```sh
kubectl get pv
# в PATH / SOURCE смотрите каталог local-path
```

## Очистка

```sh
kubectl delete -f .
```

После удаления PVC Provisioner с `Delete` снимет и PV, и каталог на диске.

