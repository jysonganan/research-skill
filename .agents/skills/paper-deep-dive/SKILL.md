---
name: paper-deep-dive
description: >-
  Read, explain, and compare AI, ML, scientific-agent, and biomedical AI papers in depth.
  Use for paper walkthroughs, contribution and conclusion summaries, method or figure
  explanations, agent architecture and tool analysis, benchmark and result critiques,
  and follow-up questions about a specific paper or a set of linked papers.
---

# Paper Deep Dive

## Read and verify

1. Identify the title and version of each supplied paper. Read the provided PDF or primary full text, including relevant figures, tables, and methods. Consult supplements, benchmark materials, and official code when they resolve a specific implementation or evaluation question. Identify the source version if differences matter.
2. Track the evidence behind each major claim. Anchor numerical results and technical descriptions to a section, figure, table, supplement, or implementation. Use source links or citations close to the relevant claims. Record which sources were accessible and qualify claims when working from partial text.
3. Distinguish author claims, observed results, and your interpretation. Mark missing details at the point where they affect interpretation. Preserve metric units, denominators, test conditions, and direction of improvement. Attribute novelty relative to the prior work you verified.

## Structure the walkthrough

- **Highlights and main contributions.** Open with the research question, the core idea, the strongest finding, and the scope of the evidence. Identify what the paper contributes, such as an algorithm, agent system, dataset, benchmark, or empirical finding. Explain how each contribution advances the stated problem.
- **Methods and architecture.** Walk through an input to an output. For agents, identify the base model, training or fine-tuning, harness, planner or controller, division of roles, state or memory, tool execution, feedback, and stopping conditions where reported. Explain who chooses the next action and what information the next step receives. Use a compact diagram when control or data flow benefits from it.
- **Tools and knowledge sources.** Map major tools, environments, corpora, databases, or expert inputs to their roles. Explain when and how knowledge enters the system, such as during training, retrieval, tool execution, or human review. Include what a tool call returns and how its result is used when documented. A table works well for several components.
- **Evaluation setup and results.** Reconstruct how tasks are generated or curated, what environment and resources agents receive, and which artifacts or trajectory events are recorded and graded. Describe data provenance and splits, reference answers, scoring rubrics or judges, metrics and aggregation, baselines, ablations, budgets, retries, and human intervention as applicable. Explain one representative task from prompt through scoring. Pair headline results with the corresponding comparator and conditions. Check whether unequal budgets, leakage, selection effects, or reward hacking could change the interpretation. Include uncertainty, variability, and failure modes where evidence permits.
- **Conclusions and practical implications.** State what the authors conclude, what the results support, and what would need further validation. Explain what a researcher could reuse and the dependencies or assumptions that affect transfer. For scientific or biomedical work, identify the validation actually performed, such as retrospective analysis, simulation, independent dataset replication, or experimental confirmation. Discuss clinical generalization only to the extent supported by the evaluated populations, outcomes, and settings.

## Teach concepts in context

Define unfamiliar terms when they first affect the argument. Explain what the concept does in this paper, then give a minimal example, equation with defined symbols, or pseudocode when that clarifies the mechanism. Keep the technical depth needed to follow the design and assess the evidence. For a narrow follow-up, answer it directly and connect it to the relevant component or figure.

For multiple papers, give each a substantive walkthrough, then compare aligned dimensions such as research objective, agent loop, knowledge access, evaluation unit, and strength of validation. Label condition differences before interpreting numerical comparisons. Skip headings that do not apply and adapt the depth to the user's question.
