Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$queuePath = Join-Path $PSScriptRoot "topic_queue.md"

function Get-QueueSections {
    param([string]$Path)
    $pending = New-Object System.Collections.Generic.List[string]
    $processed = New-Object System.Collections.Generic.List[string]
    if (-not (Test-Path $Path)) {
        return @{ Pending = $pending; Processed = $processed }
    }
    $section = "pending"
    foreach ($rawLine in (Get-Content -Path $Path -Encoding UTF8)) {
        $line = $rawLine.Trim()
        if ($line -match '^##\s+Pending Topics') { $section = "pending"; continue }
        if ($line -match '^##\s+Processed Topics') { $section = "processed"; continue }
        if ($line -match '^#' -or $line -match '^<!--' -or $line -match '^-->$' -or [string]::IsNullOrWhiteSpace($line)) { continue }
        if ($line -match '^(Put one topic|The automation always|Only when|Add any topic|When the daily|If \*\*Pending)') { continue }
        if ($section -eq "pending") {
            $cleaned = ($line -replace '^-\s*\[\s*\]\s*', '' -replace '^-\s+', '')
            if (-not [string]::IsNullOrWhiteSpace($cleaned)) { $pending.Add($cleaned) }
        } else {
            $processed.Add($line)
        }
    }
    return @{ Pending = $pending; Processed = $processed }
}

function Save-QueueSections {
    param(
        [string]$Path,
        [string[]]$PendingLines,
        [string[]]$ProcessedLines
    )
    $out = New-Object System.Collections.Generic.List[string]
    $out.Add("# Medium Topic Queue")
    $out.Add("")
    $out.Add("Put one topic, reference, or news URL per line under **Pending Topics** (any plain line, bullet, or ``- [ ]`` checkbox works).")
    $out.Add("The automation always processes the **top** pending item first, then moves it to **Processed Topics**.")
    $out.Add("Only when **Pending Topics** is completely empty will it research a trending topic automatically.")
    $out.Add("")
    $out.Add("## Pending Topics")
    foreach ($item in $PendingLines) {
        $trimmed = $item.Trim()
        if (-not [string]::IsNullOrWhiteSpace($trimmed)) {
            $clean = ($trimmed -replace '^-\s*\[\s*\]\s*', '' -replace '^-\s+', '')
            $out.Add("- [ ] $clean")
        }
    }
    $out.Add("")
    $out.Add("## Processed Topics")
    foreach ($p in $ProcessedLines) {
        if (-not [string]::IsNullOrWhiteSpace($p)) {
            $out.Add($p)
        }
    }
    $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllLines($Path, $out, $utf8NoBom)
}

$sections = Get-QueueSections -Path $queuePath

$form = New-Object System.Windows.Forms.Form
$form.Text = "Medium Topic Queue Editor"
$form.Size = New-Object System.Drawing.Size(680, 480)
$form.StartPosition = "CenterScreen"
$form.Font = New-Object System.Drawing.Font("Segoe UI", 10)

$label = New-Object System.Windows.Forms.Label
$label.Text = "Enter or paste topics, references, or news URLs (one per line).`nThe automation will process them from top to bottom before choosing trending topics:"
$label.Location = New-Object System.Drawing.Point(16, 14)
$label.Size = New-Object System.Drawing.Size(630, 44)
$form.Controls.Add($label)

$textBox = New-Object System.Windows.Forms.TextBox
$textBox.Multiline = $true
$textBox.ScrollBars = "Vertical"
$textBox.AcceptsReturn = $true
$textBox.Location = New-Object System.Drawing.Point(16, 64)
$textBox.Size = New-Object System.Drawing.Size(630, 310)
$textBox.Text = ($sections.Pending -join [Environment]::NewLine)
$form.Controls.Add($textBox)

$statusLabel = New-Object System.Windows.Forms.Label
$statusLabel.Text = "Pending count: $($sections.Pending.Count)"
$statusLabel.Location = New-Object System.Drawing.Point(16, 392)
$statusLabel.Size = New-Object System.Drawing.Size(260, 26)
$form.Controls.Add($statusLabel)

$saveBtn = New-Object System.Windows.Forms.Button
$saveBtn.Text = "Save Queue"
$saveBtn.Location = New-Object System.Drawing.Point(436, 386)
$saveBtn.Size = New-Object System.Drawing.Size(110, 34)
$saveBtn.Add_Click({
    $lines = $textBox.Lines | Where-Object { -not [string]::IsNullOrWhiteSpace($_) }
    Save-QueueSections -Path $queuePath -PendingLines $lines -ProcessedLines $sections.Processed
    $count = ($lines | Measure-Object).Count
    $statusLabel.Text = "Saved $count topic(s) to queue!"
    [System.Windows.Forms.MessageBox]::Show("Saved $count pending topic(s) to your Medium queue.", "Queue Updated", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Information) | Out-Null
})
$form.Controls.Add($saveBtn)

$closeBtn = New-Object System.Windows.Forms.Button
$closeBtn.Text = "Close"
$closeBtn.Location = New-Object System.Drawing.Point(556, 386)
$closeBtn.Size = New-Object System.Drawing.Size(90, 34)
$closeBtn.Add_Click({ $form.Close() })
$form.Controls.Add($closeBtn)

[void]$form.ShowDialog()
