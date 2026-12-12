# Gooseneck Student Container

This README was created using Microsoft Copilot. Link to Trello board here: https://trello.com/b/ZcmckTP2/it-610-project-gooseneck

Gooseneck is a lightweight student lab environment packaged in a container and accessed through a VNC viewer.

## Overview

This project provides a containerized student workspace that can be built, launched, and connected to remotely. It is designed for a classroom or lab environment where students need a consistent desktop environment with preconfigured access.

## Prerequisites

Before getting started, make sure you have:

- A Linux-based environment or compatible shell
- Access to a VNC client such as [MobaXterm](https://mobaxterm.mobatek.net/) or [TigerVNC](https://tigervnc.org/)
- Docker or the project’s required container tooling available on your system

## Running containers in Docker

The Docker scripts create one container for each UCID and save environment
data in Docker volumes. Run these scripts from the `student_container`
directory.

1. Navigate to the `student_container` directory and build the image:

```bash
cd student_container
bash build_gooseneck.sh
```

This creates a local Docker image named `student_img`. Build output is saved
to `logs/build/student_img.log`.

To rebuild without using cached Docker layers:

```bash
bash build_gooseneck.sh --no-cache
```

2. Create or start a student container:

```bash
bash run_gooseneck.sh
```

Enter the student's UCID when prompted. The script restarts the container if
it is running, starts it if it is stopped, or creates it if it does not exist.

The Docker run script maps these host ports:

| Service | Address | Username | Password |
| --- | --- | --- | --- |
| Student VNC | `127.0.0.1:5901` | `student` | `studentpass` |
| Admin VNC | `127.0.0.1:5902` | `admin` | `adminpass` |
| SSH VNC| `127.0.0.1:2222` | `root` | `rootpass` |

Only one container can use the fixed host ports at a time.

### Stop a Docker container

From `student_container`, run:

```bash
bash stop_gooseneck.sh
```

Enter the UCID used when creating the container.

### Delete a Docker container

Stop the container first, then run:

```bash
bash delete_gooseneck.sh
```

The script asks for the UCID and confirmation before deleting the container.
It also asks whether to delete the container's named volumes. Deleting volumes
permanently removes the stored student data.

## Using Kubernetes to create student pods

The Kubernetes scripts create pods, services, and persistent volume claims for
each UCID. Run these scripts from the `k8s` directory and make sure `kubectl`,
`envsubst`, and the `student_img:latest` image are available to the cluster.

1. Build the image and make it available to your Kubernetes nodes:

```bash
cd student_container
bash build_gooseneck.sh
```

The exact image-loading command depends on the Kubernetes distribution. For a
local Docker-based cluster, the image must be built or loaded so that cluster
nodes can use `student_img:latest`.

2. Navigate to the Kubernetes scripts:

```bash
cd ../k8s
```

3. Create the pod, services, and associated volumes:

```bash
bash create_k8s_gooseneck.sh <UCID>
```

Replace `<UCID>` with a cluster-safe identifier containing no spaces. The
script creates resources for `student-<UCID>` and applies any missing volumes,
pod, and service manifests. Kubernetes reports that an existing resource is
unchanged rather than creating a duplicate.

4. Forward the VNC ports from the cluster to the local machine:

```bash
bash host_k8s_gooseneck.sh <UCID>
```

Keep this command running while using VNC. It exposes:

| Service | Address | Username | Password |
| --- | --- | --- | --- |
| Student VNC | `127.0.0.1:5901` | `student` | `studentpass` |
| Admin VNC | `127.0.0.1:5902` | `admin` | `adminpass` |

Press `Ctrl+C` to stop port forwarding. This does not stop or delete the pod.

### Delete a Kubernetes student environment

From the `k8s` directory, run:

```bash
bash delete_k8s_gooseneck.sh <UCID>
```

The script prompts before deleting the pod and services, then separately
prompts before deleting the persistent volume claims. Confirming volume
deletion permanently removes the student's stored data.

## Installed Packages

| Package | Description |
| --- | --- |
| `build-essential` | Installs common C/C++ compilers and build tools. |
| `ca-certificates` | Provides trusted certificate authorities for secure network connections. |
| `cargo` | Rust package manager and build tool. |
| `curl` | Transfers data from servers using command-line HTTP and other protocols. |
| `dbus-x11` | Provides D-Bus integration for X11 desktop sessions. |
| `default-jdk` | Installs the default Java development kit. |
| `falkon` | Lightweight Qt-based web browser. |
| `gfortran` | GNU Fortran compiler. |
| `gimp` | Raster image editor for tasks such as photo editing and graphic creation. |
| `git` | Distributed source control system. |
| `golang-go` | Go programming language toolchain. |
| `inkscape` | Vector graphics editor. |
| `iproute2` | Network configuration and diagnostic tools, including `ip` and `ss`. |
| `iputils-ping` | Sends ICMP echo requests to test network connectivity. |
| `libreoffice` | Office productivity suite for documents, spreadsheets, and presentations. |
| `lxqt` | Lightweight desktop environment for the graphical workspace. |
| `mariadb-server` | MariaDB relational database server. |
| `nano` | Simple terminal-based text editor. |
| `neovim` | Modern, extensible terminal-based text editor. |
| `net-tools` | Classic networking utilities such as `ifconfig` and `netstat`. |
| `nginx` | High-performance web server, reverse proxy, and static file server. |
| `nmap` | Network discovery and security scanning tool. |
| `nodejs` | JavaScript runtime for server-side and command-line applications. |
| `npm` | Package manager for Node.js libraries and applications. |
| `openssh-client` | SSH client tools for remote login and file transfer. |
| `openssh-server` | SSH server for remote access on port 22. |
| `openssl` | Cryptographic library and command-line tools for certificates and encryption. |
| `php` | PHP scripting language and command-line runtime. |
| `postgresql` | PostgreSQL relational database server. |
| `python3` | Python programming language runtime. |
| `python3-matplotlib` | Python library for charts and other data visualizations. |
| `python3-numpy` | Python library for arrays and numerical computing. |
| `python3-pandas` | Python library for tabular data analysis and manipulation. |
| `python3-pip` | Python package installer. |
| `python3-scipy` | Python library for scientific and technical computing. |
| `python3-venv` | Tools for creating isolated Python virtual environments. |
| `rustc` | Rust programming language compiler. |
| `snapd` | Service and command-line tools for installing Snap packages. |
| `sudo` | Runs commands with elevated privileges as permitted by sudo policy. |
| `tcpdump` | Captures and analyzes network packets from the command line. |
| `tigervnc-common` | Shared components used by TigerVNC clients and servers. |
| `tigervnc-standalone-server` | TigerVNC server that provides remote graphical desktops. |
| `unzip` | Extracts files from ZIP archives. |
| `vim` | Modal terminal-based text editor. |
| `wget` | Downloads files from web and FTP servers. |
| `wireshark` | Network protocol analyzer for inspecting captured traffic. |
| `x11-xserver-utils` | Utilities for configuring X11 sessions and display settings. |
| `xterm` | Basic terminal emulator for the X11 desktop. |
| `zip` | Creates and updates ZIP archives. |
