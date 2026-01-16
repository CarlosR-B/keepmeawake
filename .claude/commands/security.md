# Security Audit

Perform a security audit of the codebase.

## Instructions

1. **Scope**: If `$ARGUMENTS` specifies files, audit those. Otherwise, audit the entire project.

2. **Check for vulnerabilities**:
   - Command injection (especially with subprocess, os.system)
   - Path traversal attacks
   - Hardcoded secrets, API keys, passwords
   - Insecure file permissions
   - Unsafe deserialization
   - SQL injection (if applicable)
   - XSS vulnerabilities (if web components exist)

3. **Dependency audit**:
   - Check requirements.txt for known vulnerable packages
   - Identify outdated dependencies
   - Flag unnecessary dependencies

4. **Configuration security**:
   - Check for debug mode in production configs
   - Verify secure defaults
   - Review environment variable handling

5. **Report format**:
   - Severity: Critical / High / Medium / Low / Info
   - Location: file:line
   - Description of vulnerability
   - Recommended fix
   - OWASP/CWE reference if applicable

## Target

$ARGUMENTS
