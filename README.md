# Research Skill

## Use in Codex

Open this repository in Codex and invoke `$paper-deep-dive` with a paper link or PDF.

## [Paper Deep Dive](.agents/skills/paper-deep-dive/SKILL.md)

Use `$paper-deep-dive` to review AI and scientific-agent papers. The review connects contributions and methods to specific evidence, including tools, knowledge sources, evaluation design, and limitations.

Try these prompts with your papers attached.

- `$paper-deep-dive Walk through one task from input to tool call to final score.`
- `$paper-deep-dive Compare these papers. Which differences in test budgets affect the conclusions?`

## Install Paper Deep Dive in ChatGPT

If your account supports Skills, you can install a personal copy under **Plugins → Skills**. From the repository root, run this command to package the instructions, display settings, and icon together.

```bash
git archive --format=zip --prefix=paper-deep-dive/ -o paper-deep-dive.zip HEAD:.agents/skills/paper-deep-dive
```

Attach `paper-deep-dive.zip` to a ChatGPT conversation and send this prompt.

> @skill-creator Validate and install the attached Paper Deep Dive skill in my personal Skills directory. Preserve its instructions, display settings, and icon. Confirm the installed name and show me an example prompt.

You can also select **Plugins → Skills → Add → Upload from your computer** and choose the same ZIP. Follow any review prompts and check **Installed** for Paper Deep Dive.

Attach a paper and try `@paper-deep-dive Explain how the authors built the benchmark and scored each task.`

The ZIP captures the committed version. To update your ChatGPT copy after the repository changes, regenerate the ZIP and ask Skill Creator to update the existing skill.

[OpenAI guide to Skills in ChatGPT](https://help.openai.com/en/articles/20001066-skills-in-chatgpt)
