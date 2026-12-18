# Distilling Non-Fiction Books into Mental Models and Actionable Rules (Chắt lọc sách phi hư cấu thành mô hình tư duy và quy tắc hành động)

> **Category / Danh mục:** Research, Learning & Critical Thinking | **Repository:** `vbc-official/res-book-distillation-action-guide` | **License:** MIT

- **EN:** Extracts the core thesis, transferable mental models, empirical evidence, boundary conditions, and concrete behavioral rules from non-fiction books without chapter-by-chapter fluff.
- **VI:** **Chắt lọc sách phi hư cấu thành mô hình tư duy và quy tắc hành động** - Trích xuất luận điểm cốt lõi, mô hình tư duy chuyển giao được, bằng chứng thực nghiệm, điều kiện biên và quy tắc hành vi cụ thể từ sách phi hư cấu mà không tóm tắt lan man.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Distilling Non-Fiction Books into Mental Models and Actionable Rules** (**Chắt lọc sách phi hư cấu thành mô hình tư duy và quy tắc hành động**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Distilling a dense business, science, history, or technical book into a high-signal reference guide.
- Turning passive reading into concrete habits, checklists, or team operating principles.
- Evaluating which parts of a popular book are empirically solid versus anecdotal storytelling.

**Sample Prompts (EN / VI):**
- *"Use `res-book-distillation-action-guide` to execute Distilling Non-Fiction Books into Mental Models and Actionable Rules for my current project."*
- *"Áp dụng skill `res-book-distillation-action-guide` (Chắt lọc sách phi hư cấu thành mô hình tư duy và quy tắc hành động) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Distilling Non-Fiction Books into Mental Models and Actionable Rules."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Ideas Over Chronology: Organize by core thesis, mental models, and actionable rules rather than summarizing Chapter 1, Chapter 2, etc.
- Evidence vs. Anecdote Separation: Distinguish rigorous research findings from survivorship-biased stories.
- Transferability & Limits: State both *how* to apply each mental model and *when* it does not apply.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Book Title & Author** | Exact book title, author, and publication year/domain. |
| **Source Material** | Book notes, highlights, chapter outline, or specific sections provided by the user. |
| **Reader Goal** | Why the user is reading it (e.g., leadership habits, system design, investing, personal productivity). |
| **Desired Output Depth** | 1-page executive brief vs. comprehensive playbook with checklists. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Book Title & Author": "<Exact book title, author, and publication year/d>",
  "Source Material": "<Book notes, highlights, chapter outline, or spec>",
  "Reader Goal": "<Why the user is reading it (e.g., leadership hab>",
  "Desired Output Depth": "<1-page executive brief vs. comprehensive playboo>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Capture the Central Thesis and Problem
  - State the book's core argument in 2-3 crisp sentences: what conventional wisdom it challenges and what it proposes.
  - Note the author's perspective, domain background, and potential blind spots.

### Step 2: Extract Core Mental Models
  - Identify the 4-8 durable mental models or frameworks introduced in the book.
  - Define each model cleanly with its underlying mechanism and a concrete example.

### Step 3: Audit Evidence Quality and Boundary Conditions
  - Note which claims rest on strong empirical data versus cherry-picked case studies.
  - Specify boundary conditions: contexts where the author's advice breaks down or backfires.

### Step 4: Translate into Actionable Rules & Habits
  - Convert abstract principles into 'If [Situation], Then [Action]' operating rules.
  - Create a 7-day or 30-day implementation experiment tailored to the reader's stated goal.

### Step 5: Synthesize Cross-Book Connections
  - Compare the book's thesis with 1-2 related foundational works (where it agrees, extends, or contradicts).
  - Produce the final high-signal distillation guide.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- No Chapter-Summary Rule: Never structure the main output as 'Chapter 1: ..., Chapter 2: ...'; synthesize around models and rules.
- Actionability Ratio: Every core mental model must pair with at least one concrete 'When to apply' rule.
- Honesty Guardrail: Only cite specific page numbers, studies, or quotes that appear in the provided notes or verified knowledge; never fabricate citations.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Writing a bloated plot summary that repeats the author's filler anecdotes.
- [!] Accepting survivorship-biased business stories as universal laws.
- [!] Leaving takeaways as vague slogans ('be more strategic') instead of testable behavioral rules.

### Verification Checklist
- [ ] 2-3 sentence core thesis and author context note.
- [ ] 4-8 extracted mental models with mechanisms and boundary conditions.
- [ ] Evidence quality audit separating data from anecdotes.
- [ ] Concrete 'If-Then' operating rules and immediate action experiment.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/res-book-distillation-action-guide.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\res-book-distillation-action-guide` (Windows) or `~/.gemini/config/plugins/res-book-distillation-action-guide` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/res-book-distillation-action-guide/` into `.agents/skills/res-book-distillation-action-guide` or `.claude/skills/res-book-distillation-action-guide`.

### Repository Layout / Cấu trúc tệp
```text
res-book-distillation-action-guide/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/res-book-distillation-action-guide/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
