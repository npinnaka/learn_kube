# Kubernetes for Beginners: Course Outline

Welcome to this short and sweet Kubernetes course! We'll be using Docker Desktop's Kubernetes to learn the basics.

Each lecture now includes a **Hands-on Demo** section with YAML files found in the `examples/` folder.

## 🎓 Course Syllabus

0.  **[Introduction and Outline](./00_Introduction_and_Outline.md)**
1.  **[Setup & Installation Guide](./00_Setup_Instructions.md)**
2.  **[Lecture 1: The Building Blocks - Pods & ReplicaSets](./01_Pods_and_ReplicaSets.md)**
    *   What is a Pod?
    *   Ensuring availability with ReplicaSets.
3.  **[Lecture 2: Manage at Scale - Deployments](./02_Deployments_and_RollingUpdates.md)**
    *   Declarative state management.
    *   Rolling updates and rollbacks.
4.  **[Lecture 3: Exposing Apps - ClusterIP & NodePort](./03_Services_Basics.md)**
    *   Why do we need Services?
    *   Internal vs. External access basics.
5.  **[Lecture 4: Direct Traffic - LoadBalancer Services](./04_LoadBalancer_Deep_Dive.md)**
    *   Using Docker Desktop's LoadBalancer.
    *   Multi-colored pages (Blue/Green) demonstration.

6.  **[Imperative Commands Cheatsheet](./Cheatsheet.md)**
    *   Quick reference for daily tasks.

## 🛠️ Prerequisites

*   **Docker Desktop** (Kubernetes must be enabled).
*   **kubectl** (Command-line tool).

See the **[Setup & Installation Guide](./00_Setup_Instructions.md)** for detailed steps.

## 🚀 Getting Started

To view this course in your browser, please run the included startup script to bypass modern browser security restrictions:

```bash
# From the project root (learn_kube)
./start-portal.sh
```

Then open **[http://localhost:8000](http://localhost:8000)** in your browser.

Check your cluster status:
```bash
kubectl cluster-info
kubectl get nodes
```
