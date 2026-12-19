# ConfigMap и Secret

- **01-configmap.yaml** — ConfigMap (`default.conf` для Nginx)
- **02-deployment-with-configmap.yaml** — ConfigMap как volume → `/etc/nginx/conf.d/` + Service `ClusterIP`
- **03-secret.yaml** — Secret `Opaque` (`foo`, `username`)
- **04-deployment-with-env-and-secret.yaml** — `env` + `secretKeyRef`

Secret хранится в Base64 (это кодирование, не шифрование).

## Запуск

```sh
# ConfigMap
kubectl apply -f 01-configmap.yaml -f 02-deployment-with-configmap.yaml
kubectl exec deploy/my-deployment-cm -- cat /etc/nginx/conf.d/default.conf
kubectl get svc my-service-cm
kubectl port-forward svc/my-service-cm 20000:80
curl 127.0.0.1:20000

# Secret + env
kubectl apply -f 03-secret.yaml -f 04-deployment-with-env-and-secret.yaml
kubectl exec deploy/my-deployment-secret -- printenv ping foo USERNAME
```

## Очистка

```sh
kubectl delete -f 01-configmap.yaml -f 02-deployment-with-configmap.yaml -f 03-secret.yaml -f 04-deployment-with-env-and-secret.yaml
```

---

# Команды ConfigMap

```bash
kubectl get configmap
# или
kubectl get cm
```

```bash
kubectl get configmap my-configmap

kubectl get configmap my-configmap -o yaml
```

---

# Команды Secret


```bash
kubectl get secret
```

```bash
kubectl get secret my-secret

kubectl get secret my-secret -o yaml
```