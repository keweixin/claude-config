#!/usr/bin/env node
/**
 * Block git hook-bypass flag (--no-verify) for security.
 * PreToolUse hook: blocks Bash commands containing git + --no-verify.
 *
 * Exit codes:
 *   0 - Allowed (no --no-verify found)
 *   1 - Blocked (--no-verify detected)
 */

const path = require('path');

const MAX_STDIN = 1024 * 1024;

/**
 * Returns the absolute path to this script's directory,
 * supporting both direct invocation and require() from hooks.json.
 */
function getScriptRoot() {
  // When run via absolute path from hooks.json
  return path.dirname(__filename);
}

function evaluate(rawInput) {
  try {
    const input = JSON.parse(rawInput);
    const command = (input.tool_input?.command || input.command || '') + ' ' + (input.tool_input?.args || '');

    // Only check git commands
    if (!command.includes('git ')) {
      return { output: rawInput, exitCode: 0 };
    }

    // Block --no-verify or --no-commit-hooks or GIT_ALLOW_NOVERIFY
    const dangerousPatterns = [
      /--no-verify/,
      /--no-commit-hooks/,
      /GIT_ALLOW_NOVERIFY=1/,
    ];

    for (const pattern of dangerousPatterns) {
      if (pattern.test(command)) {
        console.error('[block-no-verify] BLOCKED: git command with --no-verify flag is not allowed.');
        console.error('[block-no-verify] Reason: Skipping git hooks bypasses security checks.');
        console.error('[block-no-verify] If you need to commit without hooks, use a dedicated bypass workflow instead.');
        return { output: rawInput, exitCode: 1 };
      }
    }
  } catch (err) {
    // Non-blocking on parse error
  }

  return { output: rawInput, exitCode: 0 };
}

// stdin entry point
if (require.main === module) {
  let data = '';
  process.stdin.setEncoding('utf8');

  process.stdin.on('data', chunk => {
    if (data.length < MAX_STDIN) {
      data += chunk.substring(0, MAX_STDIN - data.length);
    }
  });

  process.stdin.on('end', () => {
    const result = evaluate(data);
    process.stdout.write(result.output);
    process.exit(result.exitCode);
  });
}

module.exports = { evaluate };
