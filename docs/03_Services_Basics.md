# Lecture 3: Exposing Apps - ClusterIP & NodePort

By default, Pods only communicate internally. To reach them from outside, we need Services.

## 🌉 What is a Service?

A Service provides a stable network endpoint for a set of Pods. Even if Pods are replaced, the Service's IP remains the same.

### 🌐 Type: ClusterIP (Internal only)
Use this when one app in your cluster needs to talk to another (e.g., frontend to backend).

```yaml
apiVersion: v1
kind: Service
metadata:
  name: internal-web
spec:
  selector:
    app: webserver
  ports:
    - protocol: TCP
      port: 80
      targetPort: 5678
  type: ClusterIP
```

### 🚪 Type: NodePort (External via Node IP)
Exposes the service on a specific port on each Node's IP.

```yaml
apiVersion: v1
kind: Service
metadata:
  name: external-web
spec:
  selector:
    app: webserver
  ports:
    - protocol: TCP
      port: 80
      targetPort: 5678
      nodePort: 30007
  type: NodePort
```

### 🛠️ Imperative Command
Expose a deployment:
```bash
kubectl expose deployment blue-web --type=NodePort --port=80 --target-port=5678
```

## 🧪 Hands-on Demo: Service Discovery

1.  **Deploy everything:**
    ```bash
    kubectl apply -f examples/03-services.yaml
    ```

2.  **Verify the Service:**
    ```bash
    kubectl get service nodeport-service
    ```
    *Look at the PORT(S) column (it should show 80:30007/TCP).*

3.  **Access it via NodePort (Docker Desktop):**
    Open [http://localhost:30007](http://localhost:30007) in your browser. You should see "Hello from the Service-backed Pod".

4.  **How it works:**
    - The Service is listening on port `30007` on your local node.
    - It routes traffic to port `5678` in any pod that has the label `app: service-demo`.

5.  **Cleanup:**
    ```bash
    kubectl delete -f examples/03-services.yaml
    ```

[Back to Lecture 2: Deployments](./02_Deployments_and_RollingUpdates.md) | [Go to Lecture 4: LoadBalancer](./04_LoadBalancer_Deep_Dive.md)
