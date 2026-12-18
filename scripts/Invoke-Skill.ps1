<#
.SYNOPSIS
PowerShell runner for standalone skill repository res-book-distillation-action-guide.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/res-book-distillation-action-guide'
)

$ErrorActionPreference = 'Stop'
$SkillId = '470'
$SkillSlug = 'res-book-distillation-action-guide'
$RepoUrl = 'https://github.com/vbc-official/res-book-distillation-action-guide.git'

$RequiredInputs = @(
    @{ Field = 'Book Title & Author'; Detail = 'Exact book title, author, and publication year/domain.' },
    @{ Field = 'Source Material'; Detail = 'Book notes, highlights, chapter outline, or specific sections provided by the user.' },
    @{ Field = 'Reader Goal'; Detail = 'Why the user is reading it (e.g., leadership habits, system design, investing, personal productivity).' },
    @{ Field = 'Desired Output Depth'; Detail = '1-page executive brief vs. comprehensive playbook with checklists.' }
)
$Checklist = @(
    '2-3 sentence core thesis and author context note.',
    '4-8 extracted mental models with mechanisms and boundary conditions.',
    'Evidence quality audit separating data from anecdotes.',
    'Concrete ''If-Then'' operating rules and immediate action experiment.'
)

$WorkflowSteps = @(
    @{ Step = 'Capture the Central Thesis and Problem'; Actions = @('State the book''s core argument in 2-3 crisp sentences: what conventional wisdom it challenges and what it proposes.', 'Note the author''s perspective, domain background, and potential blind spots.') },
    @{ Step = 'Extract Core Mental Models'; Actions = @('Identify the 4-8 durable mental models or frameworks introduced in the book.', 'Define each model cleanly with its underlying mechanism and a concrete example.') },
    @{ Step = 'Audit Evidence Quality and Boundary Conditions'; Actions = @('Note which claims rest on strong empirical data versus cherry-picked case studies.', 'Specify boundary conditions: contexts where the author''s advice breaks down or backfires.') },
    @{ Step = 'Translate into Actionable Rules & Habits'; Actions = @('Convert abstract principles into ''If [Situation], Then [Action]'' operating rules.', 'Create a 7-day or 30-day implementation experiment tailored to the reader''s stated goal.') },
    @{ Step = 'Synthesize Cross-Book Connections'; Actions = @('Compare the book''s thesis with 1-2 related foundational works (where it agrees, extends, or contradicts).', 'Produce the final high-signal distillation guide.') }
)
$Rules = @(
    'No Chapter-Summary Rule: Never structure the main output as ''Chapter 1: ..., Chapter 2: ...''; synthesize around models and rules.',
    'Actionability Ratio: Every core mental model must pair with at least one concrete ''When to apply'' rule.',
    'Honesty Guardrail: Only cite specific page numbers, studies, or quotes that appear in the provided notes or verified knowledge; never fabricate citations.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Distilling Non-Fiction Books into Mental Models and Actionable Rules'
            Category = 'Research, Learning & Critical Thinking'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
