# AI Assistant Configuration

## Tools
- Visual Studio Code 1.151.1
- GitHub Copilot (inline suggestions and Chat)
- Python 3.11.2

## Files
| File | Purpose |
|---|---|
| `settings.json` | Enables Copilot by language, Python editor rules, review instructions |
| `.github/copilot-instructions.md` | Python rules and the code review workflow used by Copilot Chat |

## How to use
1. Open the `ide_workflow_integration` folder in VS Code.
2. To apply the editor settings, copy `settings.json` to `.vscode/settings.json`.
3. Code review workflow: open a Python file, open Copilot Chat and type `Review this code`.

## Language-specific rules (Python)
- PEP 8, maximum line length of 88
- Type hints and docstrings
- 4-space indentation
