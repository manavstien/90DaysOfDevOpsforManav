# Day 05 – Linux Troubleshooting Runbook

## Target service
**Jenkins (Snap installation)**  
Service: `snap.jenkins.jenkins.service`  
Application: Java 21  
Jenkins version observed: `2.592`

## 1. Environment and service checks

| Command | Observation |
|---|---|
| `systemctl status snap.jenkins.jenkins.service` | Service was `active (running)` and enabled. |
| `systemctl show snap.jenkins.jenkins.service -p MainPID` | Systemd reported the launcher as the main process. |
| `ps -ef --forest \| grep -E 'jenkins\|java'` | Identified the launcher (PID 1745) and its Java child process (PID 1793) in the later snapshot. PIDs can change after a restart. |
| `sudo journalctl -u snap.jenkins.jenkins.service -n 50 --no-pager` | Logs included “Completed initialization” and “Jenkins is fully up and running”. |
| `sudo journalctl -u snap.jenkins.jenkins.service -f` | Followed new service log entries; exited with `Ctrl+C`. |

## 2. CPU and memory snapshot

| Command | Observation |
|---|---|
| `ps -p 1793 -o pid,ppid,%cpu,%mem,rss,vsz,stat,etime,comm` | Java process snapshot: PID 1793, PPID 1745, about 9.6% CPU and 6.9% memory; RSS about 515,440 KB. |
| `free -h` | 7.0 GiB RAM total, 3.7 GiB available; 4.0 GiB swap total and 0 B used. |
| `top -p 1793` | Later snapshot showed about 0.7% CPU for Java and 98.4% CPU idle overall. |
| `vmstat 1 5` | Captured short samples with no swap activity and 0 I/O wait in the displayed samples. |

**Interpretation:** The snapshots did not indicate sustained CPU saturation or memory pressure. CPU readings varied between samples, which is normal because they are time-specific measurements.

## 3. Disk and filesystem checks

| Command | Observation |
|---|---|
| `df -h` and `df -h /` | Checked filesystem capacity, including the root filesystem. No critical capacity issue was identified during this drill. |
| `sudo du -sh /var/log` | Checked the total size of system logs. |
| `sudo ls -lah /var/snap/jenkins/common/` | The common directory showed only the directory entries in the captured output. |

**Interpretation:** Disk capacity and log-directory size were checked. Exact size figures were not retained in the notes. `vmstat` showed no I/O wait in the short sample; this is not a comprehensive disk performance test.

## 4. Network and HTTP checks

| Command | Observation |
|---|---|
| `sudo ss -tulpn` | Found Java (PID 1793) listening on TCP port 8080. |
| `sudo ss -ltnp \| grep java` | Confirmed the Java process owned the listening socket on `*:8080`. |
| `curl -i http://localhost:8080` | Jenkins returned `HTTP/1.1 403 Forbidden`. Response headers identified the requester as `anonymous` and required `hudson.model.Hudson.Administer`. |

**Interpretation:** Jenkins was reachable over localhost and responded at the HTTP layer. The 403 was an authorization result: the anonymous request did not have administrator permission. It was not evidence that the process or network endpoint was down.

## 5. Quick findings

- The Jenkins systemd service was active and enabled.
- Jenkins completed initialization and logged that it was fully up and running.
- The Java application process was running and listening on TCP port 8080.
- The machine had 3.7 GiB memory available and no swap in use in the captured snapshot.
- The short `vmstat` sample showed no I/O wait or swap activity.
- An unauthenticated HTTP request returned 403 because the anonymous user lacked administrator permission.

**Overall assessment:** No clear resource exhaustion or service-startup failure was found in the snapshots collected. The HTTP 403 was consistent with Jenkins access control. This was a baseline health check, not proof that the service will remain healthy under load.

## 6. If this worsens

1. **Capture evidence before restarting:** Recheck `systemctl status`, discover the current Java PID with `pgrep -af java`, capture `top`, `free -h`, `df -h /`, `vmstat 1 5`, and recent service logs.
2. **Investigate the failing layer:** For resource symptoms, inspect disk space, memory, CPU and I/O. For access symptoms, inspect the HTTP status, Jenkins authentication, user permissions and relevant logs. Do not disable Jenkins security just to remove a 403.
3. **Escalate safely:** If the service is genuinely unhealthy, review the logs and maintenance impact, then use an approved restart/recovery procedure. If the cause remains unclear, collect a targeted Java thread dump or diagnostic trace and escalate with the evidence; avoid using `kill -9` as a first response.

---
*Credentials and the initial Jenkins administrator password are intentionally excluded. Never commit passwords, tokens, cookies or other secrets to this repository.*
