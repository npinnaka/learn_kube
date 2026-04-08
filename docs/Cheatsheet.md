# Kubernetes Imperative Commands Cheatsheet

Quick reference for common commands used during this course.

## 📦 Pods
*   `kubectl run my-pod --image=nginx` (Create a pod)
*   `kubectl get pods` (List pods)
*   `kubectl describe pod my-pod` (View details)
*   `kubectl logs my-pod` (View logs)
*   `kubectl exec -it my-pod -- sh` (Enter pod shell)
*   `kubectl delete pod my-pod` (Remove pod)

## 🔄 Deployments
*   `kubectl create deployment my-app --image=nginx --replicas=3` (Create deployment)
*   `kubectl get deployments` (List deployments)
*   `kubectl scale deployment my-app --replicas=5` (Scale up/down)
*   `kubectl set image deployment/my-app nginx=nginx:1.19` (Update image)
*   `kubectl rollout status deployment/my-app` (Check update status)
*   `kubectl rollout undo deployment/my-app` (Rollback)

## 🌐 Services
*   `kubectl expose deployment my-app --type=NodePort --port=80` (Expose via NodePort)
*   `kubectl get services` (List services)
*   `kubectl describe service my-service` (View details)
*   `kubectl delete service my-service` (Remove service)

## 🛠️ Maintenance & Debugging
*   `kubectl get nodes` (Check cluster status)
*   `kubectl cluster-info` (View cluster info)
*   `kubectl get all` (See everything in the namespace)
*   `kubectl apply -f file.yaml` (Apply configuration from file)
*   `kubectl delete -f file.yaml` (Delete configuration from file)
