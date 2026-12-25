
# Linux File Permissions Management

## Project Overview

This project demonstrates my ability to examine, interpret and modify Linux file and directory permissions to enforce appropriate access controls and protect sensitive information.

## Project Environment

- Google Cybersecurity Professional Certificate
- Course 4: Tools of the Trade: Linux and SQL
- Google Skills Linux training environment
- Bash command-line interface
- Project type: Guided practical laboratory
- Completed: December 2026

## Objective

Audit the permissions of a simulated research department's files and directories, identify unauthorized access and implement corrective security measures based on the principle of least privilege.

## Initial Permissions Assessment

I examined existing permissions using:

```bash
ls -la
```

The command displayed file permissions, ownership, group membership and hidden files.

## Security Findings

| Asset | Security Issue |
|---|---|
| project_k.txt | Unauthorized write access for others |
| .project_x.txt | Archived file with unnecessary write permissions |
| drafts | Unauthorized directory access for the group |

## Remediation

### 1. Remove Unauthorized Write Access

```bash
chmod o-w project_k.txt
```

- Before: `-rw-rw-rw-`
- After: `-rw-rw-r--`

Removed write permission from others while preserving authorized user and group permissions.

### 2. Secure the Archived Hidden File

```bash
chmod u-w,g-w,g+r .project_x.txt
```

- Before: `-rw--w----`
- After: `-r--r-----`

Removed unnecessary write permissions and ensured that the user and group retained read-only access.

### 3. Restrict Directory Access

```bash
chmod g-x drafts
```

- Before: `drwx--x---`
- After: `drwx------`

Removed the group's execute permission, restricting directory access to the owner under the configured permissions.

## Verification

After implementing each modification, I verified the updated permissions using:

```bash
ls -la
```

## Skills Demonstrated

- Linux command-line navigation
- File and directory permission auditing
- Interpretation of Linux permission strings
- Hidden file identification
- Symbolic permission management
- Access control
- Principle of least privilege
- Security remediation and verification
- Technical documentation

## Security Principles Applied

- Confidentiality
- Integrity
- Authorization
- Least privilege
- System hardening

## Lessons Learned

Linux file permissions are an essential security control. Incorrect permissions can expose sensitive information to unauthorized access or modification.

I also learned that execute permission on a directory allows users to traverse the directory, whereas execute permission on a file allows users to execute it.

## Project Report

[View the complete project report (PDF)](https://github.com/donkalonji12/cybersecurity-portfolio/blob/main/linux-security/file-permissions-management/Linux%20File%20Permissions%20Management%20-%20Don%20Kalonji.pdf)

The report contains Linux commands, security findings, before-and-after permissions, remediation steps and screenshots demonstrating the practical work performed.

## Conclusion

This project strengthened my practical understanding of Linux access control and demonstrated how to identify, remediate and verify inappropriate permissions within an authorized training environment.
