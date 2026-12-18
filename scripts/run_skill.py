#!/usr/bin/env python3
"""Python runner and input validator for res-book-distillation-action-guide."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "470",
  "slug": "res-book-distillation-action-guide",
  "title": "Distilling Non-Fiction Books into Mental Models and Actionable Rules",
  "description": "Extracts the core thesis, transferable mental models, empirical evidence, boundary conditions, and concrete behavioral rules from non-fiction books without chapter-by-chapter fluff.",
  "category": "Research, Learning & Critical Thinking",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Book Title & Author",
      "detail": "Exact book title, author, and publication year/domain."
    },
    {
      "field": "Source Material",
      "detail": "Book notes, highlights, chapter outline, or specific sections provided by the user."
    },
    {
      "field": "Reader Goal",
      "detail": "Why the user is reading it (e.g., leadership habits, system design, investing, personal productivity)."
    },
    {
      "field": "Desired Output Depth",
      "detail": "1-page executive brief vs. comprehensive playbook with checklists."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Capture the Central Thesis and Problem",
      "actions": [
        "State the book's core argument in 2-3 crisp sentences: what conventional wisdom it challenges and what it proposes.",
        "Note the author's perspective, domain background, and potential blind spots."
      ]
    },
    {
      "stepTitle": "Extract Core Mental Models",
      "actions": [
        "Identify the 4-8 durable mental models or frameworks introduced in the book.",
        "Define each model cleanly with its underlying mechanism and a concrete example."
      ]
    },
    {
      "stepTitle": "Audit Evidence Quality and Boundary Conditions",
      "actions": [
        "Note which claims rest on strong empirical data versus cherry-picked case studies.",
        "Specify boundary conditions: contexts where the author's advice breaks down or backfires."
      ]
    },
    {
      "stepTitle": "Translate into Actionable Rules & Habits",
      "actions": [
        "Convert abstract principles into 'If [Situation], Then [Action]' operating rules.",
        "Create a 7-day or 30-day implementation experiment tailored to the reader's stated goal."
      ]
    },
    {
      "stepTitle": "Synthesize Cross-Book Connections",
      "actions": [
        "Compare the book's thesis with 1-2 related foundational works (where it agrees, extends, or contradicts).",
        "Produce the final high-signal distillation guide."
      ]
    }
  ],
  "rules": [
    "No Chapter-Summary Rule: Never structure the main output as 'Chapter 1: ..., Chapter 2: ...'; synthesize around models and rules.",
    "Actionability Ratio: Every core mental model must pair with at least one concrete 'When to apply' rule.",
    "Honesty Guardrail: Only cite specific page numbers, studies, or quotes that appear in the provided notes or verified knowledge; never fabricate citations."
  ],
  "pitfalls": [
    "Writing a bloated plot summary that repeats the author's filler anecdotes.",
    "Accepting survivorship-biased business stories as universal laws.",
    "Leaving takeaways as vague slogans ('be more strategic') instead of testable behavioral rules."
  ],
  "checklist": [
    "2-3 sentence core thesis and author context note.",
    "4-8 extracted mental models with mechanisms and boundary conditions.",
    "Evidence quality audit separating data from anecdotes.",
    "Concrete 'If-Then' operating rules and immediate action experiment."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
