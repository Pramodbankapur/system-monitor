# Linux System Monitoring Script

## 1. Project Purpose

This project is a simple Bash-based Linux system monitoring script. It collects basic system information and displays CPU core count, memory usage, disk usage, and system uptime in the terminal.

The purpose of this project is to practice Linux administration and Bash scripting by automating routine system health checks.

## 2. Features

- **CPU Information:** Displays the number of available CPU cores.
- **Memory Usage:** Displays total, used, free, and available memory.
- **Disk Usage:** Displays filesystem storage capacity and usage.
- **System Uptime:** Displays how long the system has been running.
- **Execution Delay:** Uses short delays between checks to make the output easier to follow.

## 3. Requirements

- Linux operating system
- Bash shell
- Standard Linux utilities:
  - `uptime`
  - `nproc`
  - `free`
  - `df`
  - `sleep`

## 4. How to Run

Clone the repository:

```bash
git clone https://github.com/Pramodbankapur/system-monitor.git
```

Navigate to the project directory:

```bash
cd system-monitor
```

Give execution permission:

```bash
chmod +x system-monitor.sh
```

Run the script:

```bash
./system-monitor.sh
```

## 5. Example Output

```text
Checking a system.

Checking CPU..
UPTIME:
System uptime information

Total cores:
4

Checking a memory...
Total free memory:
Memory usage information

Disk report...
Total free disk:
Filesystem disk usage information

Checking uptime...
Total uptime:
System uptime information
```

*Note: Actual output depends on the system's hardware, memory, storage, and uptime.*

## 6. Project Status

This project is part of my hands-on learning journey in Linux administration, Bash scripting, Git, and DevOps.

**Author:** Pramodbankapur

Future Improvements:
Checking a SSH connection.
