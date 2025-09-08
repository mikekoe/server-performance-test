#!/bin/bash

############## Basic Server statistics performance

#####Total CPU usage

echo -e "TOTAL CPU USAGE"
top -l 1 | grep "CPU usage" | awk '{print $3+$5 "%"}'


######Total memory usage(Free vs Used Including percentage)

echo -e "\n TOTAL MEMORY USAGE (FREE VS USED INCLUDING PERCENTAGE)"
top -l 1 -s 0 | grep PhysMem | sed 's/PhysMem: //' | awk '{printf "Memory - Used: %s | Free: %s\n", $1, $3}'

######Total disk Usage (Free vs Used Including percentage)

echo -e "\n TOTAL DISK USAGE (FREE VS USED INCLUDING PERCENTAGE)"
df -h / | tail -1 | awk '{print "Disk - Used:", $3, "| Free:", $4, "| Used%:", $5}'


#######Top 5 processes by CPU Usage

echo -e "\n TOP 5 PROCESSES BY CPU USAGE"
top -l 1 -o cpu -n 5 | grep -A 5 "PID COMMAND" | tail -5


#######Top 5 processes by memory usage

echo -e "\n TOP 5 PROCESSES BY MEMORY USAGE"
top -l 1 -o mem -n 5 | grep -A 5 "PID COMMAND" | tail -5


#######Uptime

echo -e "\n UPTIME"
uptime


#########OS-Version

echo -e "\n OS-VERSION"
sw_vers -productVersion


##########Load-Average

echo -e "\n LOAD AVERAGE"
uptime | awk -F'load average:' '{print $2}'


##########Logged In Users

echo -e "\n LOGGED-IN-USERS"
whoami


##########Failed Login Attempts

echo -e "\n FAILED LOGIN ATTEMPTS"
grep "Failed password" /var/log/auth.log 2>/dev/null | wc -l


##########Successful Login Attempts

echo -e "\n SUCCESSFUL LOGIN ATTEMPTS"
grep "Accepted password" /var/log/auth.log 2>/dev/null | wc -l
