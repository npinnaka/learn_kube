# Lecture 2: Manage at Scale - Deployments

A Deployment is a high-level resource that manages a ReplicaSet, which in turn manages Pods.

## 🚀 Why Use Deployments?

Deployments are the standard way to run applications in Kubernetes. They handle:
*   **Self-healing**: Replacing pods if they fail.
*   **Rolling Updates**: Updating your app without downtime.
*   **Rollbacks**: Easily going back to a previous version.

### 📄 Deployment YAML
```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web-app
spec:
  replicas: 3
  selector:
    matchLabels:
      app: web
  template:
    metadata:
      labels:
        app: web
    spec:
      containers:
      - name: web
        image: hashicorp/http-echo
        args: ["-text=Version 1"]
```

### 🛠️ Imperative Command
Create a deployment:
```bash
kubectl create deployment web-app --image=hashicorp/http-echo --replicas=3
```

## 🔄 Rolling Updates & Rollbacks

Update the image (simulate a new version):
```bash
kubectl set image deployment/web-app web=hashicorp/http-echo:latest
```

Check the status:
```bash
kubectl rollout status deployment/web-app
```

Oops! Rollback to the previous version:
```bash
kubectl rollout undo deployment/web-app
```

## 🧪 Hands-on Demo: Zero-Downtime Updates

Let's see how Kubernetes handles updates without dropping requests.

1.  **Apply the Deployment:**
    ```bash
    kubectl apply -f examples/02-deployment.yaml
    ```

2.  **Verify 3 replicas are running:**
    ```bash
    kubectl get pods -l app=rolling-web
    ```

3.  **Perform a Rolling Update (Version 2):**
    ```bash
    kubectl set image deployment/rolling-web web=hashicorp/http-echo:latest
    # We update the environment variable too to see the text change
    kubectl patch deployment rolling-web --type='json' -p='[{"op": "replace", "path": "/spec/template/spec/containers/0/args", "value": ["-text=VERSION 2"]}]'
    ```

4.  **Watch the rollout in real-time:**
    ```bash
    kubectl rollout status deployment/rolling-web
    ```

5.  **Rollback if something goes wrong:**
    ```bash
    kubectl rollout undo deployment/rolling-web
    ```

6.  **Cleanup:**
    ```bash
    kubectl delete deployment rolling-web
    ```

[Back to Lecture 1: Pods](./01_Pods_and_ReplicaSets.md) | [Go to Lecture 3: Services](./03_Services_Basics.md)
