# Setup & Installation Guide

To follow this course, you need two main tools: **Docker Desktop** and **kubectl**.

---

## 🐋 1. Docker Desktop

Docker Desktop is the easiest way to run a single-node Kubernetes cluster on your local machine.

### 📥 Download & Install
1.  Visit the [Docker Desktop Download Page](https://www.docker.com/products/docker-desktop/).
2.  Select the version for your OS (Windows, macOS, or Linux).
3.  Run the installer and follow the on-screen instructions.

### ☸️ Enable Kubernetes
Once Docker Desktop is installed:
1.  Open **Docker Desktop Settings** (the gear icon ⚙️).
2.  Click on the **Kubernetes** tab.
3.  Check the box: **"Enable Kubernetes"**.
4.  Click **"Apply & Restart"**.
    *Note: This will download several container images (approx. 500MB) and may take a few minutes.*

---

## 🛠️ 2. Kubernetes CLI (kubectl)

`kubectl` is the command-line tool used to talk to your Kubernetes cluster.

### 📦 Installation

#### **macOS**
Using Homebrew:
```bash
brew install kubectl
```

#### **Windows**
Using Chocolatey or Scoop:
```powershell
# Chocolatey
choco install kubernetes-cli

# Scoop
scoop install kubectl
```
Or download the `.exe` directly from the [official site](https://kubernetes.io/docs/tasks/tools/install-kubectl-windows/).

#### **Linux**
Using `curl`:
```bash
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
```

---

## ✅ 3. Verify the Installation

Open your terminal (PowerShell, Terminal, or iTerm2) and run:

1.  **Check Docker version:**
    ```bash
    docker --version
    ```

2.  **Check kubectl version:**
    ```bash
    kubectl version --client
    ```

3.  **Verify Cluster Connection:**
    ```bash
    kubectl cluster-info
    ```
    *You should see a message saying "Kubernetes control plane is running at https://kubernetes.docker.internal:6443".*

---

[Back to Introduction](./00_Introduction_and_Outline.md) | [Go to Lecture 1: Pods](./01_Pods_and_ReplicaSets.md)
