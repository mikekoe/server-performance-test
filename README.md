#server-performance-test

A simple and portable Bash script that analyzes **basic server performance stats** on macOS and Linux.  
It helps system administrators, developers, and DevOps engineers quickly understand system health in one command.

---

##  Features
-  Total CPU usage (user + system)
-  Memory usage (free vs used, with percentage)
-  Disk usage (free vs used, with percentage)
-  Top 5 processes by **CPU usage**
-  Top 5 processes by **memory usage**
-  OS version and system uptime
-  Easily extendable with extra stats (load average, logged-in users, failed login attempts, etc.)

---

##  Installation

1. Clone the repository:

```bash
git clone https://github.com/mikekoe/server-performance-test.git

cd server-performance-test

chmod +x server-stats.sh

./server-stats.sh


Project URL: https://roadmap.sh/projects/server-stats
