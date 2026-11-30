# 04 — GitHub Repository Threat Investigation

## Overview

On November 29, 2026, I investigated the public `curl/curl` repository as a guided cybersecurity lab. My goal was to learn how to collect public repository information, narrow down files for review, and understand potentially suspicious commands without running the software.

I chose an established open-source project as a baseline for normal software behavior before moving into malware investigations. This was a learning exercise, not an incident response or a full security audit.

## Lab setup and scope

- Windows 11 host, VirtualBox, Ubuntu 26.04.1 LTS guest
- NAT networking; no port forwarding; additional adapters, shared clipboard, drag and drop, shared folders and USB controller disabled
- Tools: `curl`, `jq`, `base64`, `head`, `sed`, `grep`, GitHub REST API
- Read-only public API requests and targeted static analysis; no live malware or execution of repository code

## 1. Repository and account intelligence

I used the GitHub API to retrieve public metadata and `jq` to filter the information.

```bash
curl -sS https://api.github.com/repos/curl/curl | jq '{full_name, created_at, updated_at, pushed_at, stargazers_count, forks_count}'
curl -sS https://api.github.com/users/curl | jq '{login, id, type, created_at, updated_at, public_repos, followers}'
```

| Finding | Observed result |
|---|---|
| Repository created | March 18, 2010 |
| Organization created | January 27, 2016 |
| Stars | 43,738 |
| Forks | 7,529 |
| Public repositories owned by organization | 25 |

The repository predates its current organization. A transfer could explain the difference, but I did not verify the transfer history. Age and popularity alone are not proof of safety.

![Filtered repository metadata](screenshots/01-repository-metadata.png)

![Organization history](screenshots/02-organization-history.png)

## 2. Enumeration and evidence validation

An endpoint typo initially produced a misleading zero count. After correcting it, a branch-name tree request returned 35 entries, which did not match the expected repository structure. I queried branch metadata and requested the exact tree SHA instead.

```bash
curl -fsS "https://api.github.com/repos/curl/curl/git/trees/27019b1c2f8b1989824cb723048a28cee1422995?recursive=1" | jq '{sha, truncated, total_entries: (.tree | length)}'
```

The exact tree returned 4,658 entries and `truncated: false`. The reason for the original discrepancy was not established. I also resolved an unfinished shell quotation and a malformed regular expression during the lab. These mistakes helped me learn to verify results rather than assume a command succeeded.

![Unexpected count](screenshots/03-unexpected-tree-count.png)

![Exact tree count](screenshots/04-verified-tree-count.png)

![Git object classification](screenshots/05-object-classification.png)

## 3. Security triage

I filtered file paths by selected extensions and grouped the results rather than manually reviewing thousands of files.

| Category | Count |
|---|---:|
| Total tree entries | 4,658 |
| Blob entries | 4,611 |
| Directory tree entries | 47 |
| Matching file extensions | 89 |
| Python (.py) | 56 |
| Shell (.sh) | 31 |
| Batch (.bat) | 1 |
| Command (.cmd) | 1 |

These matches were investigation candidates, not malware detections. I selected `projects/Windows/generate.bat` for further review because its name and location suggested Windows development tooling. The other `.cmd` file was in an OS400 directory, illustrating why extensions alone can be misleading.

![Extension counts](screenshots/06-extension-aggregation.png)

![Selected file candidates](screenshots/07-selected-files.png)

## 4. Static script analysis

- Selected file: `projects/Windows/generate.bat`
- Size: 10,391 bytes
- Git blob SHA: `f0a78f25132997b153aeb8e3ba346f4d1616c329`
- API content encoding: Base64

I retrieved the blob through the official API and decoded its content as text. I reviewed the header and initialization instructions, then searched for security-relevant keywords. The script checked Windows compatibility, configured environment variables, changed directories and selected development versions. Many matches for `curl` were filenames, not network transfers.

![Blob metadata](screenshots/08-blob-metadata.png)

![Script initialization](screenshots/09-script-initialization.png)

![Keyword search](screenshots/10-keyword-search.png)

## 5. Context and data flow analysis

I identified two file deletion instructions: `del %3` on line 155 and `del %1` on line 298. Both were inside file existence checks. Rather than classifying the script as malicious, I traced the arguments passed to its generation and cleanup subroutines.

The observed calls referenced Visual Studio solution and project files, including `.sln`, `.vcxproj` and `.vcxproj.filters`. This supported the interpretation that the deletion instructions were intended to remove generated development files during generation or cleanup.

![Deletion context](screenshots/11-deletion-context.png)

![Subroutine argument tracing](screenshots/12-argument-tracing.png)

## Assessment

**Classification:** The reviewed behavior is consistent with legitimate development tooling.  
**Confidence:** Moderate.  
**Confirmed malicious indicators:** None identified within the reviewed evidence.

I did not perform a complete source code audit, execute the script, observe runtime behavior, inspect release assets, or verify every repository file. Filename and keyword searches are not exhaustive. No detected malicious behavior does not establish that software is safe.

## What I learned

- Collecting public intelligence through APIs and filtering JSON
- Enumerating repository contents and validating unexpected results
- Using Linux pipelines and regular expressions for security triage
- Decoding Base64 and inspecting source code without executing it
- Tracing arguments and considering context to reduce false positives
- Documenting evidence, confidence and limitations

This guided lab helped me understand why cybersecurity analysts need to investigate the purpose of an instruction rather than assume every potentially dangerous command is malicious.

*Screenshots are original lab evidence with terminal account and host identifiers masked. Public repository identifiers and technical results are retained for reproducibility.*
