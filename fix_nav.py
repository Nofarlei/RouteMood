from pathlib import Path

header = '''    <header class="topbar">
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
    </header>\n'''

for path in Path('.').glob('*.html'):
    text = path.read_text(encoding='utf-8')
    start = text.find('<header class="topbar">')
    if start == -1:
        print(f'SKIP {path}: no topbar header found')
        continue
    end = text.find('</header>', start)
    if end == -1:
        print(f'SKIP {path}: no closing header tag found')
        continue
    new_text = text[:start] + header + text[end + len('</header>'):]
    path.write_text(new_text, encoding='utf-8')
    print(f'UPDATED {path}')
