# Собирает tilda/one-block.html из ../preview.html
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot

$src    = Get-Content -Raw (Join-Path $root 'preview.html')
$style  = [regex]::Match($src, '(?s)<style>(.*?)</style>').Groups[1].Value
$fonts  = [regex]::Matches($src, '<link[^>]+fonts\.googleapis[^>]*>') | ForEach-Object { $_.Value }
$icons  = [regex]::Matches($src, '<link[^>]+rel="(?:icon|apple-touch-icon)"[^>]*>') | ForEach-Object { $_.Value }
$body   = [regex]::Match($src, '(?s)<body>(.*)</body>').Groups[1].Value
$script = [regex]::Match($body, '(?s)<script>(.*?)</script>').Groups[1].Value
$bodyNo = [regex]::Replace($body, '(?s)\s*<script>.*?</script>', '')
$bodyNo = $bodyNo.Replace('href="policy.html"', 'href="/policy"')

$debox = @'
  // Tilda: снимаем ограничение ширины у контейнеров этого блока,
  // чтобы секции шли во всю ширину экрана. Другие блоки не затрагиваются.
  (function(){
    var el = document.querySelector('.tilda-bleed');
    if (!el) return;
    var p = el.parentElement, n = 0;
    while (p && p.tagName !== 'BODY' && n < 8) {
      p.style.maxWidth = 'none';
      p.style.width = '100%';
      p.style.paddingLeft = '0';
      p.style.paddingRight = '0';
      p.style.marginLeft = '0';
      p.style.marginRight = '0';
      n++;
      if (p.classList && p.classList.contains('t-rec')) break;
      p = p.parentElement;
    }
  })();
'@

$out = @()
$out += '<!-- ============================================================'
$out += '  WINTER — Tilda: один HTML-блок'
$out += '  Вставьте ВЕСЬ этот файл в блок «Другое» -> «HTML-код» (T123).'
$out += '  Подробности — в README.md рядом с этим файлом.'
$out += '  Формы демонстрационные: для приёма заявок замените их'
$out += '  на нативный блок Tilda «Форма» (см. README).'
$out += '  Файл собран скриптом build.ps1 из ../preview.html — правки'
$out += '  лучше делать в preview.html и пересобирать.'
$out += '============================================================ -->'
$out += ''
$out += ($fonts -join "`r`n")
$out += ($icons -join "`r`n")
$out += ''
# оставляем стили Tilda живыми: reset и базовые правила действуют только внутри блока
$scoped = $style
$scoped = $scoped.Replace('*{box-sizing:border-box;margin:0;padding:0}', '.tilda-bleed,.tilda-bleed *{box-sizing:border-box;margin:0;padding:0}')
$scoped = $scoped.Replace('*{hyphens:none;-webkit-hyphens:none;-moz-hyphens:none;word-break:normal}', '.tilda-bleed,.tilda-bleed *{hyphens:none;-webkit-hyphens:none;-moz-hyphens:none;word-break:normal}')
$scoped = $scoped.Replace('img{display:block;max-width:100%}', '.tilda-bleed img{display:block;max-width:100%}')
$scoped = $scoped.Replace('a{color:inherit;text-decoration:none}', '.tilda-bleed a{color:inherit;text-decoration:none}')
# Не трогаем глобальные html/body страницы Tilda — стили живут внутри блока.
$scoped = $scoped.Replace('html{overflow-x:clip}', '.tilda-bleed{overflow-x:clip}')
$scoped = [regex]::Replace($scoped, '(?m)^  body\{', '  .tilda-bleed{')
$scoped = $scoped.Replace('p{color:var(--mid)}', '.tilda-bleed p{color:var(--mid)}')
$scoped = [regex]::Replace($scoped, '(?m)^  h1,h2,h3\{', '  .tilda-bleed h1,.tilda-bleed h2,.tilda-bleed h3{')
$scoped = [regex]::Replace($scoped, '(?m)^  h1\{', '  .tilda-bleed h1{')
$scoped = [regex]::Replace($scoped, '(?m)^  h2\{', '  .tilda-bleed h2{')
$scoped = [regex]::Replace($scoped, '(?m)^  h3\{', '  .tilda-bleed h3{')
# Глобальные утечки, опасные для Tilda-страницы: сужаем до блока.
$scoped = $scoped.Replace(':root{', '.tilda-bleed{')
$scoped = $scoped.Replace('html.is-smooth{scroll-behavior:auto}', '.tilda-bleed.is-smooth{scroll-behavior:auto}')
$scoped = [regex]::Replace($scoped, '(?m)^  a\{', '  .tilda-bleed a{')
$scoped = $scoped.Replace('  a[href^="tel:"]{', '  .tilda-bleed a[href^="tel:"]{')
$scoped = [regex]::Replace($scoped, '(?m)^  a:active\{', '  .tilda-bleed a:active{')
$scoped = $scoped.Replace('*,*::before,*::after{animation-duration:.001ms !important;animation-iteration-count:1 !important;transition-duration:.001ms !important}', '.tilda-bleed,.tilda-bleed *,.tilda-bleed *::before,.tilda-bleed *::after{animation-duration:.001ms !important;animation-iteration-count:1 !important;transition-duration:.001ms !important}')
# Состояния меню/лайтбокса висят на body, но целевые элементы гарантированно внутри нашего блока.
$scoped = $scoped.Replace('  body.menu-open .burger', '  body.menu-open .tilda-bleed .burger')
$scoped = $scoped.Replace('  body.menu-open .mnav', '  body.menu-open .tilda-bleed .mnav')

# JS: не меняем <html> и не переименовываем состояния — просто отключаем нативную плавность
# при программном скролле, чтобы она не конфликтовала с нашим lerp на странице Tilda.
$script = $script.Replace("if (smooth) root.classList.add('is-smooth');", "if (smooth) { var __bleed = document.querySelector('.tilda-bleed'); if (__bleed) __bleed.classList.add('is-smooth'); }")
$script = $script.Replace('root.scrollTop = y;', "window.scrollTo({top:y,behavior:'instant'});")
# Правила ::selection ограничиваем блоком, чтобы не менять выделение на остальных блоках Tilda
$selScope = {
  param($m)
  $pref = ($m.Groups[1].Value -split ',' | ForEach-Object { '.tilda-bleed ' + $_.Trim() }) -join ','
  $pref + '{'
}
$scoped = [regex]::Replace($scoped, '(?m)^([^{}\r\n]*::(?:(?:-moz-)?selection)[^{}\r\n]*)\{', $selScope)

$out += '<style>'
$out += '/* --- обёртка: ширина 100% от контейнера, который скрипт ниже разворачивает на весь экран --- */'
$out += '.tilda-bleed{width:100%;max-width:100%;position:relative}'
$out += ''
$out += $scoped
$out += '</style>'
$out += ''
$out += '<div class="tilda-bleed">'
$out += $bodyNo.Trim()
$out += '</div>'
$out += ''
$out += '<script>'
$out += $debox
$out += $script.Trim()
$out += '</script>'
$out += ''

$utf8 = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText((Join-Path $PSScriptRoot 'one-block.html'), ($out -join "`r`n"), $utf8)

# ---------- страница политики ----------
$psrc   = Get-Content -Raw (Join-Path $root 'policy.html')
$pstyle = [regex]::Match($psrc, '(?s)<style>(.*?)</style>').Groups[1].Value
$pfonts = [regex]::Matches($psrc, '<link[^>]+fonts\.googleapis[^>]*>') | ForEach-Object { $_.Value }
$picons = [regex]::Matches($psrc, '<link[^>]+rel="(?:icon|apple-touch-icon)"[^>]*>') | ForEach-Object { $_.Value }
$pbody  = [regex]::Match($psrc, '(?s)<body>(.*)</body>').Groups[1].Value
$pscript = [regex]::Match($pbody, '(?s)<script>(.*?)</script>').Groups[1].Value
$pbody  = [regex]::Replace($pbody, '(?s)\s*<script>.*?</script>', '')
$pbody  = $pbody.Replace('href="preview.html"', 'href="/"')
$pstyle = $pstyle.Replace('*{box-sizing:border-box;margin:0;padding:0}', '.tilda-bleed,.tilda-bleed *{box-sizing:border-box;margin:0;padding:0}')
$pstyle = $pstyle.Replace('a{color:inherit;text-decoration:none}', '.tilda-bleed a{color:inherit;text-decoration:none}')
$pstyle = $pstyle.Replace(':root{', '.tilda-bleed{')
$pstyle = $pstyle.Replace('html{scroll-behavior:smooth;overflow-x:clip}', '.tilda-bleed{overflow-x:clip}')
$pstyle = [regex]::Replace($pstyle, '(?m)^  body\{', '  .tilda-bleed{')
$pstyle = [regex]::Replace($pstyle, '(?m)^  h1\{', '  .tilda-bleed h1{')
$pstyle = [regex]::Replace($pstyle, '(?m)^([^{}\r\n]*::(?:(?:-moz-)?selection)[^{}\r\n]*)\{', $selScope)

$pout = @()
$pout += '<!-- WINTER — политика конфиденциальности. Вставьте в HTML-код (T123) на отдельной странице. -->'
$pout += ($pfonts -join "`r`n")
$pout += ($picons -join "`r`n")
$pout += '<style>'
$pout += '.tilda-bleed{width:100%;max-width:100%;position:relative}'
$pout += $pstyle
$pout += '</style>'
$pout += '<div class="tilda-bleed">'
$pout += $pbody.Trim()
$pout += '</div>'
$pout += '<script>'
$pout += $debox
$pout += $pscript.Trim()
$pout += '</script>'

[System.IO.File]::WriteAllText((Join-Path $PSScriptRoot 'policy.html'), ($pout -join "`r`n"), $utf8)

Get-ChildItem $PSScriptRoot -File | Select-Object Name, Length
