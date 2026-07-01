$header = @'
    <header class="topbar">
      <a href="index.html" class="brand">
        <div class="brand-logo-container">
          <img class="brand-logo" src="assets/route-mood-logo.svg" alt="RouteMood logo" />
        </div>
      </a>
      <nav class="nav-links">
        <a href="index.html">דף פתיחה</a>
        <a href="questionnaire.html">שאלון AI</a>
        <a href="home.html">בית</a>
        <a href="maps.html">מפות</a>
        <a href="budget.html">תקציב</a>
        <a href="weather.html">מזג אוויר</a>
        <a href="profile.html">פרופיל</a>
        <a href="login.html">התחבר</a>
        <a href="register.html">הרשם</a>
      </nav>
    </header>
'@

Get-ChildItem -Path . -Filter *.html | ForEach-Object {
    $path = $_.FullName
    $text = [System.IO.File]::ReadAllText($path, [System.Text.Encoding]::UTF8)
    $pattern = '<header class="topbar">.*?</header>'
    $new = [System.Text.RegularExpressions.Regex]::Replace($text, $pattern, $header, [System.Text.RegularExpressions.RegexOptions]::Singleline)
    if ($new -ne $text) {
        [System.IO.File]::WriteAllText($path, $new, [System.Text.Encoding]::UTF8)
        Write-Host "UPDATED $path"
    }
}
