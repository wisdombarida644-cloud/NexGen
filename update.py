import os
import re

dir_path = "c:\\Users\\wisdo\\OneDrive\\Documents\\company-website-design"
files = [
    "index.html", "team.html", "projects.html", "pricing.html",
    "portfolio-wisdo.html", "portfolio-elias.html", "portfolio-maya.html", "portfolio-jordan.html"
]

for f in files:
    filepath = os.path.join(dir_path, f)
    with open(filepath, 'r', encoding='utf-8') as file:
        content = file.read()
    
    # Add hamburger button and mobile menu to headers
    if '<button class="md:hidden text-white"' not in content:
        target = '</nav>\n        </div>\n    </header>'
        replacement = """</nav>
            <button class="md:hidden text-white hover:text-primary transition-colors p-2" onclick="document.getElementById('mobileMenu').classList.toggle('hidden')">
                <svg class="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16"/></svg>
            </button>
        </div>
        <!-- Mobile Nav Menu -->
        <div id="mobileMenu" class="hidden md:hidden bg-[#0A0B14] border-b border-white/10 px-6 py-6 absolute w-full top-20 left-0 shadow-2xl">
            <div class="flex flex-col gap-6">
                <a href="index.html" class="text-white font-medium hover:text-primary transition-colors text-lg">Home</a>
                <a href="projects.html" class="text-white font-medium hover:text-primary transition-colors text-lg">Projects</a>
                <a href="team.html" class="text-white font-medium hover:text-primary transition-colors text-lg">Our Team</a>
                <a href="pricing.html" class="text-white font-medium hover:text-primary transition-colors text-lg">Pricing</a>
            </div>
        </div>
    </header>"""
        content = content.replace(target, replacement)
        
    with open(filepath, 'w', encoding='utf-8') as file:
        file.write(content)

# Update prices in pricing.html
pricing_path = os.path.join(dir_path, "pricing.html")
with open(pricing_path, 'r', encoding='utf-8') as file:
    content = file.read()
    content = content.replace('<span class="text-4xl font-bold font-display text-white">Custom</span>\n                    <span class="text-gray-500 font-medium ml-2">Quote</span>', '<span class="text-4xl font-bold font-display text-white">$999</span>\n                    <span class="text-gray-500 font-medium ml-2">Starting at</span>')
    content = content.replace('<span class="text-4xl font-bold font-display text-white">Full Build</span>', '<span class="text-4xl font-bold font-display text-white">$4,999</span>\n                    <span class="text-gray-500 font-medium ml-2">Starting at</span>')
    content = content.replace('<span class="text-4xl font-bold font-display text-white">Monthly</span>', '<span class="text-4xl font-bold font-display text-white">$49</span>\n                    <span class="text-gray-500 font-medium ml-2">/ month</span>')
with open(pricing_path, 'w', encoding='utf-8') as file:
    file.write(content)

# Add Socials to Portfolios
for p in ["portfolio-wisdo.html", "portfolio-elias.html", "portfolio-maya.html", "portfolio-jordan.html"]:
    filepath = os.path.join(dir_path, p)
    name = p.split('-')[1].split('.')[0].capitalize()
    with open(filepath, 'r', encoding='utf-8') as file:
        content = file.read()
    
    socials = f'''<div class="mt-8 pt-8 border-t border-white/10 flex flex-wrap gap-4">
                    <a href="mailto:{name.lower()}@nexgentech.com" class="flex items-center gap-2 text-sm text-gray-400 hover:text-white"><svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z"/></svg> Email</a>
                    <a href="#" class="flex items-center gap-2 text-sm text-gray-400 hover:text-primary"><svg class="w-4 h-4" fill="currentColor" viewBox="0 0 24 24"><path d="M19 0h-14c-2.761 0-5 2.239-5 5v14c0 2.761 2.239 5 5 5h14c2.762 0 5-2.239 5-5v-14c0-2.761-2.238-5-5-5zm-11 19h-3v-11h3v11zm-1.5-12.268c-.966 0-1.75-.79-1.75-1.764s.784-1.764 1.75-1.764 1.75.79 1.75 1.764-.783 1.764-1.75 1.764zm13.5 12.268h-3v-5.604c0-3.368-4-3.113-4 0v5.604h-3v-11h3v1.765c1.396-2.586 7-2.777 7 2.476v6.759z"/></svg> LinkedIn</a>
                    <a href="#" class="flex items-center gap-2 text-sm text-gray-400 hover:text-white"><svg class="w-4 h-4" fill="currentColor" viewBox="0 0 24 24"><path d="M12 0c-6.626 0-12 5.373-12 12 0 5.302 3.438 9.8 8.207 11.387.599.111.793-.261.793-.577v-2.234c-3.338.726-4.033-1.416-4.033-1.416-.546-1.387-1.333-1.756-1.333-1.756-1.089-.745.083-.729.083-.729 1.205.084 1.839 1.237 1.839 1.237 1.07 1.834 2.807 1.304 3.492.997.107-.775.418-1.305.762-1.604-2.665-.305-5.467-1.334-5.467-5.931 0-1.311.469-2.381 1.236-3.221-.124-.303-.535-1.524.117-3.176 0 0 1.008-.322 3.301 1.23.957-.266 1.983-.399 3.003-.404 1.02.005 2.047.138 3.006.404 2.291-1.552 3.297-1.23 3.297-1.23.653 1.653.242 2.874.118 3.176.77.84 1.235 1.911 1.235 3.221 0 4.609-2.807 5.624-5.479 5.921.43.372.823 1.102.823 2.222v3.293c0 .319.192.694.801.576 4.765-1.589 8.199-6.086 8.199-11.386 0-6.627-5.373-12-12-12z"/></svg> GitHub</a>
                </div>'''
    
    if "mailto:" not in content:
        content = content.replace('</div>\n            </div>\n        </div>\n\n        <h3', f'</div>\n                {socials}\n            </div>\n        </div>\n\n        <h3')
    
    with open(filepath, 'w', encoding='utf-8') as file:
        file.write(content)
