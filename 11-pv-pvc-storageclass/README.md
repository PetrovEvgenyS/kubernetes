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

---

# Команды PersistentVolumeClaim

```bash
kubectl get pvc

kubectl describe pvc pvc-name
```

## Пояснение

```bash
kubectl get pvc

NAME        STATUS   VOLUME                                     CAPACITY   ACCESS MODES   STORAGECLASS   VOLUMEATTRIBUTESCLASS   AGE
fileshare   Bound    pvc-9f0bfc1e-cdbd-498d-922e-b616db9e493d   1Gi        RWO            local-path     <unset>                 6m27s
```

- **NAME** — имя PVC (`fileshare`)
- **STATUS** — `Bound`: PVC связан с PV. `Pending` — ещё ждёт том или Pod
- **VOLUME** — имя созданного PV
- **CAPACITY** — выданный размер
- **ACCESS MODES** — как том можно монтировать:
  - `RWO` (ReadWriteOnce) — чтение/запись с **одной ноды** (несколько Pod на этой ноде можно)
  - `ROX` (ReadOnlyMany) — только чтение со **многих нод**
  - `RWX` (ReadWriteMany) — чтение/запись со **многих нод**
  - `RWOP` (ReadWriteOncePod) — чтение/запись только **одним Pod** во всём кластере
  - `local-path` даёт только `RWO`
- **STORAGECLASS** — класс, из которого взяли том (`local-path`)
- **VOLUMEATTRIBUTESCLASS** — доп. атрибуты тома; `<unset>` — не заданы
- **AGE** — сколько PVC существует

# Команды PersistentVolume

```bash
kubectl get pv

kubectl describe pv pvcname
```

