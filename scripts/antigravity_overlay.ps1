Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
Add-Type -AssemblyName PresentationCore, WindowsBase

$screen = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds

# Fullscreen transparent click-through edge highlight
$edgeForm = New-Object System.Windows.Forms.Form
$edgeForm.FormBorderStyle = 'None'
$edgeForm.TopMost = $true
$edgeForm.ShowInTaskbar = $false
$edgeForm.StartPosition = 'Manual'
$edgeForm.Location = New-Object System.Drawing.Point(0, 0)
$edgeForm.Size = New-Object System.Drawing.Size($screen.Width, $screen.Height)
$edgeForm.BackColor = [System.Drawing.Color]::Magenta
$edgeForm.TransparencyKey = [System.Drawing.Color]::Magenta

$edgeForm.Add_Paint({
    param($s, $e)
    $g = $e.Graphics
    $brush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
        (New-Object System.Drawing.Point(0, 0)),
        (New-Object System.Drawing.Point($screen.Width, $screen.Height)),
        [System.Drawing.Color]::Cyan,
        [System.Drawing.Color]::DeepPink
    )
    $pen = New-Object System.Drawing.Pen($brush, 6)
    $g.DrawRectangle($pen, 3, 3, $screen.Width - 6, $screen.Height - 6)
})

# Top banner
$form = New-Object System.Windows.Forms.Form
$form.FormBorderStyle = 'None'
$form.TopMost = $true
$form.ShowInTaskbar = $false
$form.StartPosition = 'Manual'
$form.BackColor = [System.Drawing.Color]::FromArgb(20, 24, 34)
$form.Opacity = 0.92
$form.Width = 360
$form.Height = 64
$form.Location = New-Object System.Drawing.Point((($screen.Width - $form.Width) / 2), 12)

$title = New-Object System.Windows.Forms.Label
$title.Text = "Antigravity using your computer"
$title.ForeColor = [System.Drawing.Color]::FromArgb(120, 200, 255)
$title.Font = New-Object System.Drawing.Font("Segoe UI", 11, [System.Drawing.FontStyle]::Bold)
$title.AutoSize = $false
$title.TextAlign = 'MiddleCenter'
$title.Dock = 'Top'
$title.Height = 32

$sub = New-Object System.Windows.Forms.Label
$sub.Text = "Press Esc to stop it"
$sub.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
$sub.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Regular)
$sub.AutoSize = $false
$sub.TextAlign = 'MiddleCenter'
$sub.Dock = 'Fill'

$form.Controls.Add($sub)
$form.Controls.Add($title)

# Unique AI pointer cursor overlay
$cross = New-Object System.Windows.Forms.Form
$cross.FormBorderStyle = 'None'
$cross.TopMost = $true
$cross.ShowInTaskbar = $false
$cross.StartPosition = 'Manual'
$cross.BackColor = [System.Drawing.Color]::Magenta
$cross.TransparencyKey = [System.Drawing.Color]::Magenta
$cross.Width = 36
$cross.Height = 36

$cross.Add_Paint({
    param($s, $e)
    $g = $e.Graphics
    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
    $pts = @(
        (New-Object System.Drawing.Point(6, 4)),
        (New-Object System.Drawing.Point(24, 16)),
        (New-Object System.Drawing.Point(15, 19)),
        (New-Object System.Drawing.Point(12, 28))
    )
    $fill = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(220, 0, 220, 255))
    $outline = New-Object System.Drawing.Pen([System.Drawing.Color]::White, 2)
    $g.FillPolygon($fill, $pts)
    $g.DrawPolygon($outline, $pts)
})

$timer = New-Object System.Windows.Forms.Timer
$timer.Interval = 30
$timer.Add_Tick({
    $pos = [System.Windows.Forms.Cursor]::Position
    $cross.Location = New-Object System.Drawing.Point(($pos.X - 20), ($pos.Y - 20))
    if ([System.Windows.Input.Keyboard]::IsKeyDown([System.Windows.Input.Key]::Escape)) {
        $timer.Stop()
        $cross.Close()
        $edgeForm.Close()
        $form.Close()
    }
})

$edgeForm.Show()
$cross.Show()
$timer.Start()
[System.Windows.Forms.Application]::Run($form)
