# Mini-DistCC: Distributed Build System

## Overview
This project implements a simplified distributed build system similar to `distcc`. It distributes C compilation tasks to worker nodes over SSH to parallelize the build process.

## Features
- **Local Preprocessing:** Resolves headers locally (`gcc -E`) to avoid dependency issues on workers.
- **Distributed Compilation:** Uses `scp` and `ssh` to compile on remote nodes.
- **Parallel Execution:** The coordinator script runs tasks in parallel background jobs.

## How to Run
1. Configure the `WORKER_IP` in `mini-distcc.sh`.
2. Make scripts executable:
   ```bash
   chmod +x build.sh mini-distcc.sh