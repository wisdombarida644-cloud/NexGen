# Add Contact link to nav & update email in all pages except contact.html

$pages = @("index.html", "team.html", "projects.html", "pricing.html",
           "portfolio-wisdo.html", "portfolio-elias.html", "portfolio-maya.html", "portfolio-jordan.html")

foreach ($f in $pages) {
    $c = Get-Content $f -Raw -Encoding UTF8

    # 1. Add Contact link in desktop nav (after Pricing link, before closing </nav>)
    if ($c -notmatch 'href="contact\.html"') {
        $c = $c -replace '(<a href="pricing\.html"[^<]*>Pricing</a>)\s*(</nav>|</\s*nav>)',
            '$1' + "`r`n                " + '<a href="contact.html" class="text-gray-400 font-medium text-sm hover:text-white transition-colors relative group">Contact<span class="absolute -bottom-1 left-0 w-0 h-0.5 bg-primary transition-all group-hover:w-full"></span></a>' + "`r`n            " + '$2'
    }

    # 2. Add Contact link in mobile drawer (after pricing mobile link)
    if ($c -notmatch "href='contact\.html'") {
        $c = $c -replace "(href='pricing\.html'[^<]*>Pricing</a>)\s*(</div>\s*</div>\s*</header>)",
            '$1' + "`r`n                " + "<a href='contact.html' class='text-white font-medium hover:text-primary transition-colors text-lg'>Contact</a>" + "`r`n            " + '$2'
    }

    # 3. Replace placeholder emails in footer CTA with real one
    $c = $c -replace 'mailto:hello@nexgentech\.com', 'mailto:wisdombarida644@gmail.com'
    $c = $c -replace '>hello@nexgentech\.com<', '>wisdombarida644@gmail.com<'

    $c | Set-Content $f -Encoding UTF8
    Write-Host "Updated: $f"
}

Write-Host "All pages updated!"
