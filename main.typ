#import "@preview/touying:0.7.3": *
#import themes.university: *

#import "@preview/numbly:0.1.0": numbly

#let TODO = text(fill: red, weight: "bold")[TODO:]

#show: university-theme.with(
  aspect-ratio: "16-9",
  config-info(
    title: [Towards Agentic Code Difficulty],
    subtitle: [Measuring How Hard Code Is for Agents to Reproduce],
    author: [Yifan Su],
    date: datetime.today(),
  ),
)

#set heading(numbering: numbly("{1}.", default: "1.1"))

#title-slide(authors: ([Yifan Su]))

#outline(depth: 1)

= Introduction

== Motivation

=== The Rise of Coding Agents

#TODO Data and facts regarding the use of the coding agent

#pagebreak()

=== Code Complexity

Yet we still evaluate code difficulty using human-oriented metrics

Human developer VS LLM Agent

Does the same notion of difficulty apply?

Existing complexity metrics were never designed for autonomous code synthesis.

#TODO improve visualization

== Problem Statement

Human Complexity ≠ Agent Difficulty

#slide[
*Traditional Metrics Measure*:
- Readability
- Maintainability
- Control flow complexity
- Cognitive load
][
*Agents Face Different Challenges*:
- Search difficulty
- Constraint satisfaction
- Long-range reasoning
- Semantic ambiguity
- Iterative repair
]

== Research Questions


+ How can we define code difficulty for autonomous agents?
+ Do traditional software complexity metrics predict agentic difficulty?
+ Can agentic difficulty improve benchmark construction?

= Agentic Difficulty

== Definition

*Agentic Difficulty*: The effort required for an agent to generate behaviorally equivalent code

*Key Insight*: Difficulty is measured empirically through solving behavior. Not by static analysis alone

*Possible Signals*:
- Success rate
- Number of retries
- Repair iterations
- Token usage
- Solve time

= Methodology

== Benchmark Construction

#TODO pipeline figure

Construct Tasks -> Provide Specification -> Agent Attempts Solution -> Evaluate Behavioral Equivalence -> Aggregate Difficulty Score

== Equivalence Evaluation

- *Challenge*: Generated code may differ syntactically but still solve the task.
- *Our Definition*: Behavioral equivalence via test suites.
  - passes all tests
  - satisfies observable behavior

== Difficulty Metric

#TODO pick one

$ D(t) = 1 − "SuccessRate"(t) $

$ D(t) = alpha dot "TokenCost" + beta dot "RepairIterations" + gamma dot "SolveTime" $

= Empirical Analysis

== Correlation with Traditional Metrics

Do traditional metrics predict agentic difficulty?

#TODO results for correlation, expect: weak or moderate correlation

== Failure Cases

#TODO example cases which: 1. easy to solve by human(traditional matrics) 2. agents failed a lot

== Interpretation

Why Existing Metrics Fail?
#utils.fit-to-height(1fr)[
#table(
  columns: (1fr, 1fr),
  inset: 10pt,
  table.header(
    [*Traditional Metrics*],	[*Agentic Difficulty*],
  ),
  [Control flow],	[Search complexity],
  [Readability],	[Constraint satisfaction],
  [Maintainability],	[Synthesis difficulty],
  [Local structure],	[Semantic reasoning]
)]

= Applications & Implications

== Benchmark Design

*Current Benchmark Problems*:
- contaminated tasks
- overly easy problems
- poor difficulty calibration

*Proposed Use*: Use agentic difficulty to
- calibrate benchmark hardness
- select representative tasks
- construct adaptive evaluations

== Broader Implications

*Potential applications*:
- evaluating coding agents
- adaptive training
- capability tracking
- repository-level benchmarking

= Limitations

== Agent Dependence

Difficulty depends on:
- model
- prompting strategy
- tools
- context window

== Others

- *Benchmark Contamination*: \
  Training exposure may reduce apparent difficulty

- *Equivalence Approximation*: \
  Passing tests ≠ full semantic correctness

- *Computational Cost*: \
  Large-scale evaluation can be expensive

== Future Work

Can we estimate difficulty without running agents?

- LLM Judge with existing models
- Predictive models of agentic difficulty

= Conclusion

- Existing complexity metrics are human-oriented
- Agent synthesis introduces new notions of difficulty
- Benchmark-based evaluation enables empirical measurement
- Traditional metrics may poorly predict agentic difficulty
