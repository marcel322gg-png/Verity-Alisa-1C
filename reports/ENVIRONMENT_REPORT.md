# Environment Report — VERITY ALISA AI

**Audit date:** 2026-12-03  
**Scope:** Prompt 001, read-only machine inspection and repository bootstrap.

## Workspace and repository

- Requested project root: D:\Windows-Lib\1C\Verity_alisa.
- Codex session working directory: C:\Users\<user>\Documents\ChatGPT\verity_alisa_1c (different from the requested root).
- Target root was used only after scoped filesystem approval.
- Before bootstrap, the target contained three .1CD files, 1C companion files, 1Cv8Log/, 1Cv8JobScheduler/, two PowerShell scripts, the supplied ZIP and a root copy of Prompt 001. These databases, logs, scheduler data and original files were preserved.
- No project source/docs structure or .git directory existed at the target root. The initial sandbox Git query was denied; after scoped access Git confirmed that the target was outside an existing repository and initialized a local repository at the project root. No commit was created.
- Starter archive: 64 entries, 1,671,764 bytes compressed, 1,778,716 bytes uncompressed. All paths were under the single expected package root; no duplicate normalized names, absolute paths or traversal segments were found. Required instruction, README, index and Prompt 001 files were present.
- No archive file conflicted with a pre-existing target path. The original root-level setup scripts and Prompt 001 copy remain unchanged.
- The original imported ZIP remains at the project root and is ignored by Git.

## Windows and tools

- Windows registry reports Windows 10 Enterprise LTSC 2024 Evaluation, display version 24H2, build 26100.9974.
- PowerShell: 7.6.9, 64-bit process on a 64-bit OS.
- Git: 2.56.0.windows.2 at D:\Windows-Lib\Git\cmd\git.exe; local repository initialized at the project root, no remote and no commit.
- Get-CimInstance Win32_OperatingSystem was attempted but access to CIM was denied. Registry and [Environment]::OSVersion supplied the reported OS facts.

## 1C:Enterprise and EDT

- C:\Program Files\1cv8\common\1cestart.exe exists. Its Windows file and product versions both report 8.3.27.1859.
- No 1cv8.exe, 1cv8c.exe or 1cv8s.exe was found in the checked standard platform locations (C:\Program Files\1cv8 and C:\Program Files (x86)\1cv8, recursive targeted executable-name check). The detected launcher alone does not prove that Designer, client or server runtime binaries are installed.
- D:\Windows-Lib\1C\install\8.3.27.1859 contains platform installation media. It is not evidence that those binaries are installed and was not executed.
- No 1CE.exe, 1CECmd.exe or eclipse.exe candidate, EDT command, or matching 1C/EDT uninstall entry was found in the checked standard locations/metadata.
- Installed platform edition, client/server component set, architecture of platform binaries, licensing state and EDT compatibility remain unverified. Host OS architecture is x64; that does not establish platform architecture.
- Because EDT was not detected, its version-specific project wizard/template and supported native project creation workflow could not be verified. No EDT project/configuration metadata was fabricated. Prompt 002 is blocked until compatible EDT availability and workflow are verified.

## Evidence and limitations

- Relevant paths inspected: target root; C:\Program Files\1cv8; standard 1C/1cv8 program folders; D:\Windows-Lib\1C\install\8.3.27.1859; 1C platform and Windows uninstall/registration metadata.
- No whole-disk search, provider/API request, installer, test, build, database operation, client launch, service operation, publication, or system setting change was performed.
- Mascot PNG: 1254 × 1254; SHA-256 5eabef6b3a490d0e79dbef07378e889d43e0ab848021c294ef1c1b46f6b3e603, matching the package manifest.



