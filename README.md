# 🏠 Kubernetes Homelab Guide

<!-- Add badges here if you like (e.g., License, Build Status, k8s version) -->
![K8s Version](https://img.shields.io/badge/kubernetes-v1.29-blue)
![License](https://img.shields.io/badge/license-MIT-green)

## 📖 Introduction

Welcome to my Kubernetes Homelab repository. This project documents the journey of building a bare-metal Kubernetes cluster at home.

**Goal:** <!-- e.g., To create a highly available cluster using GitOps principles to host personal services. -->

## 🏗 Architecture

<!-- Optional: Insert a diagram here. MermaidJS is great for this. -->
<!-- Example:
```mermaid
graph TD;
    Internet-->Router;
    Router-->LoadBalancer;
    LoadBalancer-->MasterNodes;
    LoadBalancer-->WorkerNodes;


## 🛠 Tech Stack

- **Hypervisor:** [Proxmox VE](https://www.proxmox.com/) - Type-1 Hypervisor for managing virtual machines and resources.
- **OS:** [Talos Linux](https://www.talos.dev/) - A modern, security-focused, and immutable operating system built specifically for Kubernetes.
- **Provisioning:** [Terraform](https://www.terraform.io/) / [OpenTofu](https://opentofu.org/) - Infrastructure as Code to automate Proxmox VM creation.
- **Management:** `talosctl` - CLI tool for managing the Talos nodes and cluster configuration.

## 🚀 Getting Started

### Prerequisites
- **K8s nodes**: three or more k8s worker machines for running containerized applications. Any desktops or laptops would be fine.
- **Switch**: creating a local network for k8s nodes and allowing them to communicate via ethernet cables. You don't necessarily need it if your nodes have wifi capabilities. 
- **Router**: connecting the local network(k8s nodes and your main desktop or laptop) to the internet, working as a Gateway where Network Address Translation happens from the perspective of k8s nodes.
- **USB**: to store the Proxmox Virtual Environment ISO. K8s nodes will boot from it.

Below is the list of what I actually bought for this project.
- [HP EliteDesk 800 G3 Mini Intel i5-7500 3.40Ghz 16GB RAM 256GB](https://www.ebay.com/sch/i.html?_nkw=HP+EliteDesk+800+G3+Mini+Intel+i5-7500+3.40Ghz+16GB+RAM+256GB+Windows+11+Pro&_sacat=0&_from=R40&_trksid=m570.l1313&_odkw=HP+EliteDesk+800+G3+Mini+Intel+i5-7500&_osacat=0)
- [90W AC Adapter Power Supply For HP EliteDesk Desktop Mini 705 800 G1 G2 G3 P](https://www.ebay.com/itm/184762063863)
- [GL.iNet GL-MT3000 (Beryl AX) Portable Travel Router](https://www.ebay.com/sch/i.html?_nkw=GL.iNet+GL-MT3000+%28Beryl+AX%29+Portable+Travel+Router&_sacat=0&_from=R40&_trksid=p2332490.m570.l1313)
- [TP-Link TL-SG105, 5 Port Gigabit Desktop Switch](https://a.co/d/0cTK4YzR)
- [Ethernet Cable Pack](https://a.co/d/0d0mLgHL)
- [128GB Dual USB](https://a.co/d/0bvbH5vn)


### Deployment Steps

#### **1. Set up the router**

Follow [the official user guide](https://docs.gl-inet.com/router/en/4/user_guide/gl-mt3000/). The key parts are:
    
1. Power on
1. Connect your laptop to the router via wifi
1. Log in to the Beryl AX router web UI(http://192.168.8.1)
1. Connect the Beryl AX router to the ISP's router using either **Ethernet** or **Repeater**. I select the "Repeater" mode because the Beryl AX router is located in the second floor while the ISP's router in the first floor.

The successful setup would look like below:
![Router Setup](./docs/images/router-setup.png)


#### **2. Connect k8s nodes to the router**

Connect each k8s node and the Beryl AX router to the switch using the ethernet cable. Please refer to my setup below:
![Hardware Setup](./docs/images/router-switch-node.png)

The k8s nodes being connected, go to the Beryl AX router web UI > Clients. You will see your laptop and k8s nodes appear on the list:
![Router Clients](./docs/images/router-clients.png)

The current network topolgy should look like below:
![Router Topology](./docs/images/router-topology.png)


#### **3. Create Bootable Proxmox VE USB





1. **Infrastructure Provisioning:** Use the Terraform files in `/terraform` to spin up the control plane and worker nodes on Proxmox.
2. **Cluster Configuration:** Generate the machine configurations using `talosctl gen config`.
3. **Bootstrap:** Apply the configurations and bootstrap the cluster:
   ```bash
   talosctl apply-config --insecure --nodes <node-ip> --file controlplane.yaml
   talosctl bootstrap --nodes <control-plane-ip>
   ```
4. **Retrieve Kubeconfig:**
   ```bash
   talosctl kubeconfig .
  