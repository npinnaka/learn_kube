# Lecture 1: The Building Blocks - Pods & ReplicaSets

Welcome to Kubernetes! Today, we start with the smallest units of deployment.

## 📦 What is a Pod?

A Pod is the smallest deployable object in Kubernetes. It typically contains one container (like a web server) and shares resources like storage and network.

### 🛠️ Imperative Command
Create a simple pod:
```bash
kubectl run blue-pod --image=hashicorp/http-echo --port=5678 -- -text="Hello from Pod"
```

### 📄 Declarative YAML
```yaml
apiVersion: v1
kind: Pod
metadata:
  name: blue-pod
spec:
  containers:
  - name: web
    image: hashicorp/http-echo
    args: ["-text=Hello from Pod"]
    ports:
    - containerPort: 5678
```

## 🤖 Ensuring Availability with ReplicaSets

Pods can die! ReplicaSets ensure that a specified number of pod replicas are running at any given time.

### 📄 ReplicaSet YAML Snippet
```yaml
apiVersion: apps/v1
kind: ReplicaSet
metadata:
  name: blue-rs
spec:
  replicas: 3
  selector:
    matchLabels:
      app: blue-web
  template:
    metadata:
      labels:
        app: blue-web
    spec:
      containers:
      - name: web
        image: hashicorp/http-echo
        args: ["-text=Hello from Blue RS"]
```

## 🧪 Hands-on Demo: Running your first Pod

Let's put this into practice!

1.  **Create the Pod using a YAML file:**
    ```bash
    kubectl apply -f examples/01-pod.yaml
    ```

2.  **Check the status:**
    ```bash
    kubectl get pods
    ```
    *Wait until the STATUS is `Running`.*

3.  **View the logs (see the message from the container):**
    ```bash
    kubectl logs blue-pod
    ```

4.  **Port-forward to see it in your browser:**
    ```bash
    kubectl port-forward blue-pod 8080:5678
    ```
    Now open `http://localhost:8080` in your browser!

5.  **Cleanup:**
    ```bash
    kubectl delete pod blue-pod
    ```

## 🔍 Useful Commands
*   `kubectl get pods` - List all pods.
*   `kubectl describe pod <name>` - Get details about a specific pod.
*   `kubectl delete pod <name>` - Delete a pod.

[Back to Introduction](./00_Introduction_and_Outline.md) | [Go to Lecture 2: Deployments](./02_Deployments_and_RollingUpdates.md)
