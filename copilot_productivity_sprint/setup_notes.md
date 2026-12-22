# Setup Notes: Copilot Productivity Sprint

## Environment

| Item | Version |
|---|---|
| Operating system | ChromeOS (Chromebook), Linux development environment, x64, kernel 6.6.147-09723-g76038b445ba2 |
| IDE: Visual Studio Code | 1.151.1 |
| AI assistant | GitHub Copilot in VS Code |
| Copilot extension(s), if listed | Bundled with VS Code: @github/copilot 1.0.125-1, @microsoft/copilot-sdk 2.0.12 |
| Git | 2.39.5 |
| Language runtime | Python 3.11.2 |

## Setup steps

1. Turn on the Linux development environment in ChromeOS settings.
2. Download the VS Code `.deb` (x64) from https://code.visualstudio.com/Download, move it to **Linux files**, and install it in Terminal with `sudo apt install ./code_*amd64.deb`.
3. Open VS Code and select **Sign In** (title bar) or the Copilot icon in the status bar.
4. Sign in with a GitHub account and authorize it in the browser. Accounts without a subscription can use Copilot Free, which has a monthly allowance.
5. Create a test file, write a comment describing a function, and confirm that an inline suggestion appears. Press `Tab` to accept it.
6. Open the Chat view and send a short question to confirm it answers.

## Verification

- [x] Signed in to GitHub in VS Code
- [x] Inline suggestions work
- [x] Copilot Chat works

## Sprint conditions

- Manual round: inline suggestions and AI chat turned off (setting `chat.disableAIFeatures`).
- AI-assisted round: both turned on.
