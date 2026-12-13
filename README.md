# Research Skill

Paper Deep Dive reviews AI and research papers. 

Extract the repository ZIP or clone the repository. Open the folder that contains this README. The project skills live in two hidden directories.

| Tool | Project skill | Invoke in the tool |
| --- | --- | --- |
| Claude Code | `.claude/skills/paper-deep-dive/SKILL.md` | `/paper-deep-dive` |
| Codex | `.agents/skills/paper-deep-dive/SKILL.md` | `$paper-deep-dive` |
| OpenCode | `.agents/skills/paper-deep-dive/SKILL.md` | Ask to use `paper-deep-dive` |

## Optional installation across projects

Use the skill directly in this repository or link it across projects on macOS or Linux. For cross-project use, keep the extracted folder or clone in a permanent location and run **one** command from the repository root.

| Command | User-level link |
| --- | --- |
| `sh install.sh codex` | `~/.agents/skills/paper-deep-dive` |
| `sh install.sh claude` | `~/.claude/skills/paper-deep-dive` |
| `sh install.sh opencode` | `~/.config/opencode/skills/paper-deep-dive` or the corresponding path under `$XDG_CONFIG_HOME` |
| `sh install.sh all` | Creates the Codex and Claude Code links. OpenCode reads both locations by default. |

The [installer](install.sh) uses symbolic links, so edits carry over to future sessions. 

## Use in OpenCode

OpenCode discovers project skills in both `.agents/skills/` and `.claude/skills/`. You can use Paper Deep Dive from this repository without running the installer.

Open a terminal in the folder containing this README and start OpenCode.

```bash
opencode
```

**Review a paper online.** Replace `[URL]` with the paper link and enter the prompt in OpenCode.

```text
Use the paper-deep-dive skill to analyze [URL]. Explain the main contributions,
agent architecture, and evidence behind the authors’ conclusions.
```

**Review a local PDF.** Save the paper as `paper.pdf` next to this README or substitute its file path.

```text
Use the paper-deep-dive skill to review paper.pdf. Trace one evaluation task
from the initial prompt through tool calls to the final score.
```

OpenCode can also select the skill automatically when your question matches its description. See the [OpenCode skills guide](https://opencode.ai/docs/skills/).

## Use in Claude Code

In the Claude Code prompt, type `/paper-deep-dive` followed by a paper URL or a local PDF path and your question.

For example, save a paper as `paper.pdf` in the repository root and try this prompt.

```text
/paper-deep-dive Read paper.pdf. Trace one benchmark task from the initial prompt through tool calls to the final score.
```

For a comparison, supply both papers.

```text
/paper-deep-dive Compare paper-a.pdf and paper-b.pdf. How do the baselines and retry budgets affect the conclusions?
```

Run `/skills` in Claude Code to check that Paper Deep Dive appears under project skills. See the [Claude Code skills guide](https://code.claude.com/docs/en/skills) for details.

## Use in Codex

Open this repository in Codex and invoke `$paper-deep-dive` with a paper link or PDF.

Try these prompts with your papers attached.

- `$paper-deep-dive Walk through one task from input to tool call to final score.`
- `$paper-deep-dive Compare these papers. Which differences in test budgets affect the conclusions?`

## Install Paper Deep Dive in ChatGPT

If ChatGPT, you can install a personal copy under **Plugins → Skills**. 

```bash
git archive --format=zip --prefix=paper-deep-dive/ -o paper-deep-dive.zip HEAD:.agents/skills/paper-deep-dive
```

If you downloaded the repository ZIP, compress the `.agents/skills/paper-deep-dive/` folder as `paper-deep-dive.zip` instead.

Attach `paper-deep-dive.zip` to a ChatGPT conversation and send this prompt.

> @skill-creator Validate and install the attached Paper Deep Dive skill in my personal Skills directory. Preserve its instructions, display settings, and icon. Confirm the installed name and show me an example prompt.

You can also select **Plugins → Skills → Add → Upload from your computer** and choose the same ZIP. Follow any review prompts and check **Installed** for Paper Deep Dive.

Attach a paper and try `@paper-deep-dive Explain how the authors built the benchmark and scored each task.`


[OpenAI guide to Skills in ChatGPT](https://help.openai.com/en/articles/20001066-skills-in-chatgpt)


