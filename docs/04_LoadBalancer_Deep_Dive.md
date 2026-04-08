# Lecture 4: Direct Traffic - LoadBalancer Services

This is the ultimate way to expose applications! In the cloud, this creates a real load balancer (AWS ELB, GCP LB, Azure LB). In **Docker Desktop**, it assigns `localhost` as the External IP.

## 🎡 LoadBalancer Demonstration

We will deploy two sets of pods: **Blue** and **Green**. Our LoadBalancer will route traffic to BOTH of them simultaneously!

### 📄 Deployment YAML (Simplified)
We use a special web image that prints its hostname and a "color" message.

```yaml
# BLUE DEPLOYMENT
apiVersion: apps/v1
kind: Deployment
metadata:
  name: blue-web
spec:
  replicas: 3
  selector:
    matchLabels:
      app: webserver
      version: blue
  template:
    metadata:
      labels:
        app: webserver
        version: blue
    spec:
      containers:
      - name: web
        image: hashicorp/http-echo:latest
        args: ["-text=BLUE PAGE: Hostname: $(HOSTNAME)"]
        env:
        - name: HOSTNAME
          valueFrom:
            fieldRef:
              fieldPath: metadata.name

---
# GREEN DEPLOYMENT
apiVersion: apps/v1
kind: Deployment
metadata:
  name: green-web
spec:
  replicas: 3
  selector:
    matchLabels:
      app: webserver
      version: green
  template:
    metadata:
      labels:
        app: webserver
        version: green
    spec:
      containers:
      - name: web
        image: hashicorp/http-echo:latest
        args: ["-text=GREEN PAGE: Hostname: $(HOSTNAME)"]
        env:
        - name: HOSTNAME
          valueFrom:
            fieldRef:
              fieldPath: metadata.name
```

### 📄 Service YAML
Notice that the selector only uses `app: webserver`, so it will pick up both blue and green pods!

```yaml
apiVersion: v1
kind: Service
metadata:
  name: lb-service
spec:
  selector:
    app: webserver
  ports:
    - protocol: TCP
      port: 80
      targetPort: 5678
  type: LoadBalancer
```

## 🚀 Let's Try It!

1.  **Apply the full example:**
    ```bash
    kubectl apply -f examples/04-load-balancer-demo.yaml
    ```

2.  **Verify the service:**
    ```bash
    kubectl get svc lb-service
    ```
    *Wait until EXTERNAL-IP shows as `localhost`.*

3.  **Test the Load Balancer:**
    Open your browser to [http://localhost](http://localhost) and refresh several times. 
    
    *Note: If you only see one pod, your browser might be keeping the connection alive. Try using `curl` or our test script in your terminal for a more accurate test:*
    
    **Option A: Single test with `curl`**
    ```bash
    # Run this multiple times
    curl http://localhost
    ```
    
    **Option B: Continuous test with script**
    Run our provided test script to see the traffic switching automatically:
    ```bash
    # Make sure you are in the project root (learn_kube)
    bash examples/test-load-balancer.sh
    ```
    You should see:
    - `BLUE PAGE: Hostname: blue-web-...`
    - `GREEN PAGE: Hostname: green-web-...`

4.  **Why am I seeing the same pod? (Common Issues)**
    - **Browser Keep-Alive:** Browsers reuse the same TCP connection for multiple requests. This makes traffic look "sticky". Use `curl` to see the real load balancing in action.
    - **Session Affinity:** Kubernetes Services have a setting called `sessionAffinity`. By default, it's `None`. If it were set to `ClientIP`, it would always send you to the same pod.
    - **Docker Desktop Lag:** Sometimes it takes a few seconds for the LoadBalancer to fully register all endpoints.

5.  **Scale a deployment:**
    ```bash
    kubectl scale deployment green-web --replicas=5
    ```
    *Now you will see more GREEN results than BLUE ones!*

6.  **Cleanup:**
    ```bash
    kubectl delete -f examples/04-load-balancer-demo.yaml
    ```

[Back to Lecture 3: Services](./03_Services_Basics.md) | [Go to Introduction](./00_Introduction_and_Outline.md)
