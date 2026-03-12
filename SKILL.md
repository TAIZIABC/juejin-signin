---
name: juejin-signin
description: Automate daily check-in process for Juejin (掘金) website using playwright-cli. Use this skill when users need to complete daily sign-in tasks on juejin.cn, or when they want to automate the sign-in workflow using saved authentication state.
---

# Juejin Signin

## Overview

This skill provides automated daily check-in functionality for Juejin (掘金) website. It uses playwright-cli to automate the sign-in process with pre-saved authentication state, enabling one-click daily sign-in to earn minerals (矿石) rewards.

## Quick Start

To perform automated Juejin sign-in:

```bash
bash .codebuddy/skills/juejin-signin/scripts/signin.sh
```

Or use a custom authentication file:
```bash
bash .codebuddy/skills/juejin-signin/scripts/signin.sh /path/to/your/auth.json
```

The script will:
1. Check for playwright-cli installation
2. Verify the presence of authentication state file
3. Load saved login credentials
4. Navigate to the sign-in page
5. Automatically click the sign-in button
6. Display the reward received

## Requirements

### Prerequisites

1. **playwright-cli** must be installed:
   ```bash
   npm install -g @playwright/cli@latest
   ```

2. **Authentication state file** (`juejin-auth.json`) must exist (user-specific, not included in skill)

### Initial Setup (First-time Use)

Each user must generate their own authentication state file. Use the setup helper script for convenience:

**Method 1: Using the setup helper script (recommended)**

```bash
bash .codebuddy/skills/juejin-signin/scripts/setup-auth.sh
```

The script will:
1. Open a persistent browser with Juejin
2. Guide you through the login process
3. Automatically save the authentication state
4. Close the browser when done

**Method 2: Manual setup**

1. Open Juejin with persistent browser mode:
   ```bash
   playwright-cli open --persistent --headed 'https://juejin.cn/'
   ```

2. Manually log in to your Juejin account in the opened browser

3. Save authentication state to project root:
   ```bash
   playwright-cli state-save juejin-auth.json
   ```

4. Close the browser:
   ```bash
   playwright-cli close
   ```

**Important Security Notes**:
- The `juejin-auth.json` file contains sensitive authentication credentials
- **Do not share** this file with others
- **Do not commit** this file to version control
- Add `juejin-auth.json` to your `.gitignore` file
- See `.gitignore.example` for reference

## Manual Sign-in Process

For more control or debugging, execute steps manually:

```bash
# 1. Open browser
playwright-cli open 'https://juejin.cn/'

# 2. Load authentication state
playwright-cli state-load juejin-auth.json

# 3. Navigate to sign-in page
playwright-cli goto 'https://juejin.cn/user/center'

# 4. Take snapshot to find elements
playwright-cli snapshot --filename=snapshot.yaml

# 5. Click sign-in button
playwright-cli click 'e294'
# Or use button text
playwright-cli click "立即签到"

# 6. Close browser
playwright-cli close
```

## Troubleshooting

### Issue: "访问异常" (Access Error)

**Cause**: Not logged in or authentication state expired

**Solution**: Re-authenticate and update `juejin-auth.json`:
```bash
playwright-cli open --persistent --headed 'https://juejin.cn/'
# Complete login in browser
playwright-cli state-save juejin-auth.json
playwright-cli close
```

### Issue: Sign-in button not found

**Cause**: Page structure changed or element reference outdated

**Solution**: Run snapshot to inspect current page structure:
```bash
playwright-cli snapshot --filename=debug.yaml
# View debug.yaml to find current button reference
```

### Issue: playwright-cli not found

**Solution**: Install playwright-cli:
```bash
npm install -g @playwright/cli@latest
```

## Page Elements

- **Sign-in button**: Reference `e294` or text "立即签到"
- **Success indicator**: Page displays "签到成功" (Sign-in successful) and mineral reward amount

## Resources

### scripts/signin.sh
Automated sign-in shell script that executes the complete workflow. Handles prerequisite checks, authentication loading, and sign-in execution. Supports custom authentication file path as a parameter.

### scripts/setup-auth.sh
Interactive helper script that guides users through generating their authentication state file. Opens a persistent browser, guides through login, and saves the state automatically.

### references/workflow.md
Detailed documentation of the sign-in process, manual execution steps, and troubleshooting guide. Reference this for understanding the workflow or debugging issues.

### .gitignore.example
Example gitignore configuration showing how to protect sensitive authentication files from being committed to version control.
