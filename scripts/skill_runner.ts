import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
