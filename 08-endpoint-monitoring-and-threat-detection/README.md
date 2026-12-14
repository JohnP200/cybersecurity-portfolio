# Endpoint Monitoring and Threat Detection

**Focus:** Endpoint security / detection engineering / introductory SOC analysis  
**Environment:** Windows 11 virtual machine in VirtualBox  
**Tools:** PowerShell, Sysmon, VirusTotal, Python, Sigma CLI  
**Scope:** Authorized local lab and fictional SOC scenarios

## Objective

Monitor Windows process activity, investigate historical events, develop and refine detection rules, and practice evidence-based alert triage.

## What I did

1. Enumerated running processes and examined parent-child relationships, including `wininit.exe` → `services.exe` → `svchost.exe`.
2. Checked ten sampled `svchost.exe` executable paths, verified the digital signature, and looked up the SHA-256 hash on VirusTotal without uploading the executable.
3. Enabled the available Windows Sysmon feature and installed its monitoring service and driver.
4. Reviewed process creation (Event ID 1) and termination (Event ID 5), correlated historical Notepad activity using process GUIDs, and extracted structured XML fields in PowerShell.
5. Generated harmless PowerShell test activity and filtered for a specific marker.
6. Created two experimental Sigma rules for Excel launching PowerShell or CMD and converted them to SPL using the Splunk backend and `splunk_windows` pipeline.
7. Tested equivalent detection logic using five simulated records, removed an unjustified broad `Get-Date` exclusion, and compared both versions.
8. Prioritized four fictional alerts and completed a simulated SOC investigation and ticket with guidance.

## Observations

| Attribute | Observation |
| --- | --- |
| Sampled svchost paths | 10 of 10 in Windows System32 |
| Digital signature | Valid |
| VirusTotal hash lookup | 0 of 68 vendors flagged the file at the time |
| Sysmon installation | Service and driver started |
| Recorded marker test | 1 intended match, 3 intended nonmatches |
| Sigma-to-SPL conversions | 2 successful |
| Simulated V1 logic tests | 5 of 5 passed |
| Regression comparison | 1 intended change, 4 unchanged |
| Sample matches | V1: 2 of 5; V2: 3 of 5 |
| Simulated SOC ticket | Benign positive; closed |

## Analysis

The executable path, signature and reputation results were consistent with a legitimate Windows file, but do not prove that the endpoint or all process behavior was safe. Structured field extraction improved the specificity of my searches. Filtering a six-event sample to process creation returned three records relevant to that investigation.

Removing the broad `Get-Date` exception allowed the revised detection to match an additional simulated event without changing the other four decisions. This improves the intended matching coverage but may increase legitimate alerts. A matching detection is not proof of an attack, and business authorization matters when deciding whether to close or escalate an alert.

**Limits of the evidence:** The marker exercise used real, harmless VM events. The five Sigma logic tests used fictional data and equivalent PowerShell logic, not the Sigma matcher or a live Splunk search. The rules are experimental. No live malware, production incident, Wazuh deployment, or complete SIEM deployment was involved. The sample pass rate is not real-world threat detection accuracy.

## Evidence

- [Sampled svchost executable paths](screenshots/01-svchost-paths.png)
- [Digital signature](screenshots/02-signature.png)
- [VirusTotal hash reputation](screenshots/03-virustotal.png)
- [Sysmon installation](screenshots/04-sysmon-installation.png)
- [Recorded marker results](screenshots/05-marker-results.png)
- [Original Sigma conversion](screenshots/06-sigma-v1-conversion.png)
- [Revised Sigma conversion](screenshots/07-sigma-v2-conversion.png)
- [Simulated validation summary](screenshots/08-validation-summary.png)
- [Regression comparison](screenshots/09-regression-comparison.png)

## Project files

- [Original Sigma rule](rules/excel_spawning_powershell_or_cmd.yml) and [revised rule](rules/excel_spawning_powershell_or_cmd.v2.yml)
- [Original SPL](queries/excel_spawning_powershell_or_cmd.spl) and [revised SPL](queries/excel_spawning_powershell_or_cmd.v2.spl)
- [PowerShell validation and comparison script](scripts/validate-and-compare.ps1) (reconstructed from lab commands; simulated data only)
- [Simulated investigation ticket](SOC-0042.md)

## Skills practiced

- Windows process investigation and executable verification
- Sysmon event filtering, structured XML extraction and historical correlation
- PowerShell scripting and Boolean logic
- Sigma rule development and SPL conversion
- Detection validation, tuning and regression comparison
- SOC alert triage, classification and evidence-based reporting

## Next steps

Test the generated queries against appropriately indexed data, validate the actual Sigma rules using supported matching tools, and expand testing to include missing fields and other edge cases.

**Privacy:** Selected screenshots are sanitized copies; original captures are excluded. Identifying user paths, process IDs and unnecessary timestamps have been masked where visible.
