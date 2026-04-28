# Script to ensure ALL pages end with the rich footer before </body></html>

$richFooter = @'

    <footer class="bg-[#030308] border-t border-white/5 mt-auto">
        <!-- Top CTA strip -->
        <div class="border-b border-white/5 py-12 px-6">
            <div class="max-w-7xl mx-auto flex flex-col md:flex-row items-center justify-between gap-8">
                <div>
                    <h3 class="font-display text-3xl font-bold text-white mb-2">Have a project in mind?</h3>
                    <p class="text-gray-500 font-light">Let's build something exceptional together.</p>
                </div>
                <a href="mailto:hello@nexgentech.com" class="shrink-0 px-8 py-4 rounded-full bg-gradient-to-r from-primary to-secondary text-white font-bold hover:opacity-90 transition-opacity shadow-[0_0_30px_rgba(0,212,255,0.3)]">hello@nexgentech.com</a>
            </div>
        </div>
        <!-- Main footer grid -->
        <div class="py-16 px-6">
            <div class="max-w-7xl mx-auto grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-12">
                <!-- Brand -->
                <div class="col-span-1 sm:col-span-2 lg:col-span-1">
                    <a href="index.html" class="flex items-center gap-2 mb-5">
                        <div class="w-9 h-9 rounded-xl bg-gradient-to-br from-primary to-secondary flex items-center justify-center">
                            <svg class="w-5 h-5 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z"/></svg>
                        </div>
                        <span class="font-display font-bold text-2xl text-white">NexGen<span class="text-primary">.</span></span>
                    </a>
                    <p class="text-gray-500 text-sm leading-relaxed mb-6 max-w-xs">Engineering high-performance web apps, mobile solutions, and digital infrastructure for ambitious businesses.</p>
                    <div class="flex gap-3">
                        <a href="#" class="w-9 h-9 rounded-full bg-white/5 border border-white/10 flex items-center justify-center text-gray-400 hover:text-primary hover:border-primary transition-all">
                            <svg class="w-4 h-4" fill="currentColor" viewBox="0 0 24 24"><path d="M24 4.557c-.883.392-1.832.656-2.828.775 1.017-.609 1.798-1.574 2.165-2.724-.951.564-2.005.974-3.127 1.195-.897-.957-2.178-1.555-3.594-1.555-3.179 0-5.515 2.966-4.797 6.045-4.091-.205-7.719-2.165-10.148-5.144-1.29 2.213-.669 5.108 1.523 6.574-.806-.026-1.566-.247-2.229-.616-.054 2.281 1.581 4.415 3.949 4.89-.693.188-1.452.232-2.224.084.626 1.956 2.444 3.379 4.6 3.419-2.07 1.623-4.678 2.348-7.29 2.04 2.179 1.397 4.768 2.212 7.548 2.212 9.142 0 14.307-7.721 13.995-14.646.962-.695 1.797-1.562 2.457-2.549z"/></svg>
                        </a>
                        <a href="#" class="w-9 h-9 rounded-full bg-white/5 border border-white/10 flex items-center justify-center text-gray-400 hover:text-primary hover:border-primary transition-all">
                            <svg class="w-4 h-4" fill="currentColor" viewBox="0 0 24 24"><path d="M19 0h-14c-2.761 0-5 2.239-5 5v14c0 2.761 2.239 5 5 5h14c2.762 0 5-2.239 5-5v-14c0-2.761-2.238-5-5-5zm-11 19h-3v-11h3v11zm-1.5-12.268c-.966 0-1.75-.79-1.75-1.764s.784-1.764 1.75-1.764 1.75.79 1.75 1.764-.783 1.764-1.75 1.764zm13.5 12.268h-3v-5.604c0-3.368-4-3.113-4 0v5.604h-3v-11h3v1.765c1.396-2.586 7-2.777 7 2.476v6.759z"/></svg>
                        </a>
                        <a href="#" class="w-9 h-9 rounded-full bg-white/5 border border-white/10 flex items-center justify-center text-gray-400 hover:text-white hover:border-white/30 transition-all">
                            <svg class="w-4 h-4" fill="currentColor" viewBox="0 0 24 24"><path d="M12 0c-6.626 0-12 5.373-12 12 0 5.302 3.438 9.8 8.207 11.387.599.111.793-.261.793-.577v-2.234c-3.338.726-4.033-1.416-4.033-1.416-.546-1.387-1.333-1.756-1.333-1.756-1.089-.745.083-.729.083-.729 1.205.084 1.839 1.237 1.839 1.237 1.07 1.834 2.807 1.304 3.492.997.107-.775.418-1.305.762-1.604-2.665-.305-5.467-1.334-5.467-5.931 0-1.311.469-2.381 1.236-3.221-.124-.303-.535-1.524.117-3.176 0 0 1.008-.322 3.301 1.23.957-.266 1.983-.399 3.003-.404 1.02.005 2.047.138 3.006.404 2.291-1.552 3.297-1.23 3.297-1.23.653 1.653.242 2.874.118 3.176.77.84 1.235 1.911 1.235 3.221 0 4.609-2.807 5.624-5.479 5.921.43.372.823 1.102.823 2.222v3.293c0 .319.192.694.801.576 4.765-1.589 8.199-6.086 8.199-11.386 0-6.627-5.373-12-12-12z"/></svg>
                        </a>
                        <a href="#" class="w-9 h-9 rounded-full bg-white/5 border border-white/10 flex items-center justify-center text-gray-400 hover:text-pink-400 hover:border-pink-400/50 transition-all">
                            <svg class="w-4 h-4" fill="currentColor" viewBox="0 0 24 24"><path d="M12 2.163c3.204 0 3.584.012 4.85.07 3.252.148 4.771 1.691 4.919 4.919.058 1.265.069 1.645.069 4.849 0 3.205-.012 3.584-.069 4.849-.149 3.225-1.664 4.771-4.919 4.919-1.266.058-1.644.07-4.85.07-3.204 0-3.584-.012-4.849-.07-3.26-.149-4.771-1.699-4.919-4.92-.058-1.265-.07-1.644-.07-4.849 0-3.204.013-3.583.07-4.849.149-3.227 1.664-4.771 4.919-4.919 1.266-.057 1.645-.069 4.849-.069v-2.162zm0-2.163c-3.259 0-3.667.014-4.947.072-4.358.2-6.78 2.618-6.98 6.98-.059 1.281-.073 1.689-.073 4.948 0 3.259.014 3.668.072 4.948.2 4.358 2.618 6.78 6.98 6.98 1.281.058 1.689.072 4.948.072 3.259 0 3.668-.014 4.948-.072 4.354-.2 6.782-2.618 6.979-6.98.059-1.28.073-1.689.073-4.948 0-3.259-.014-3.667-.072-4.947-.196-4.354-2.617-6.78-6.979-6.98-1.281-.059-1.69-.073-4.949-.073zm0 5.838c-3.403 0-6.162 2.759-6.162 6.162s2.759 6.163 6.162 6.163 6.162-2.759 6.162-6.163c0-3.403-2.759-6.162-6.162-6.162zm0 10.162c-2.209 0-4-1.79-4-4 0-2.209 1.791-4 4-4s4 1.791 4 4c0 2.21-1.791 4-4 4zm6.406-11.845c-.796 0-1.441.645-1.441 1.44s.645 1.44 1.441 1.44c.795 0 1.439-.645 1.439-1.44s-.644-1.44-1.439-1.44z"/></svg>
                        </a>
                    </div>
                </div>
                <!-- Navigation -->
                <div>
                    <h5 class="text-white font-bold text-sm tracking-widest uppercase mb-6">Navigate</h5>
                    <ul class="space-y-4">
                        <li><a href="index.html" class="text-gray-500 text-sm hover:text-white transition-colors flex items-center gap-2 group"><span class="w-4 h-px bg-gray-700 group-hover:bg-primary group-hover:w-6 transition-all"></span>Home</a></li>
                        <li><a href="projects.html" class="text-gray-500 text-sm hover:text-white transition-colors flex items-center gap-2 group"><span class="w-4 h-px bg-gray-700 group-hover:bg-primary group-hover:w-6 transition-all"></span>Projects</a></li>
                        <li><a href="team.html" class="text-gray-500 text-sm hover:text-white transition-colors flex items-center gap-2 group"><span class="w-4 h-px bg-gray-700 group-hover:bg-primary group-hover:w-6 transition-all"></span>Our Team</a></li>
                        <li><a href="pricing.html" class="text-gray-500 text-sm hover:text-white transition-colors flex items-center gap-2 group"><span class="w-4 h-px bg-gray-700 group-hover:bg-primary group-hover:w-6 transition-all"></span>Pricing</a></li>
                    </ul>
                </div>
                <!-- Services -->
                <div>
                    <h5 class="text-white font-bold text-sm tracking-widest uppercase mb-6">Services</h5>
                    <ul class="space-y-4">
                        <li><span class="text-gray-500 text-sm">Web Applications</span></li>
                        <li><span class="text-gray-500 text-sm">Mobile App Development</span></li>
                        <li><span class="text-gray-500 text-sm">Enterprise SaaS</span></li>
                        <li><span class="text-gray-500 text-sm">API &amp; Integrations</span></li>
                        <li><span class="text-gray-500 text-sm">Cloud Hosting &amp; DevOps</span></li>
                        <li><span class="text-gray-500 text-sm">UI/UX &amp; Graphics Design</span></li>
                    </ul>
                </div>
                <!-- Contact -->
                <div>
                    <h5 class="text-white font-bold text-sm tracking-widest uppercase mb-6">Contact Us</h5>
                    <ul class="space-y-4">
                        <li class="flex items-start gap-3">
                            <svg class="w-4 h-4 text-primary shrink-0 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z"/></svg>
                            <a href="mailto:hello@nexgentech.com" class="text-gray-500 text-sm hover:text-white transition-colors">hello@nexgentech.com</a>
                        </li>
                        <li class="flex items-start gap-3">
                            <svg class="w-4 h-4 text-primary shrink-0 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 5a2 2 0 012-2h3.28a1 1 0 01.948.684l1.498 4.493a1 1 0 01-.502 1.21l-2.257 1.13a11.042 11.042 0 005.516 5.516l1.13-2.257a1 1 0 011.21-.502l4.493 1.498a1 1 0 01.684.949V19a2 2 0 01-2 2h-1C9.716 21 3 14.284 3 6V5z"/></svg>
                            <span class="text-gray-500 text-sm">+1 (555) 987-6543</span>
                        </li>
                        <li class="flex items-start gap-3">
                            <svg class="w-4 h-4 text-primary shrink-0 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"/><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"/></svg>
                            <span class="text-gray-500 text-sm">San Francisco, CA, USA</span>
                        </li>
                        <li class="flex items-start gap-3">
                            <svg class="w-4 h-4 text-primary shrink-0 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"/></svg>
                            <span class="text-gray-500 text-sm">Mon–Fri, 9am–6pm EST</span>
                        </li>
                    </ul>
                </div>
            </div>
        </div>
        <!-- Bottom bar -->
        <div class="border-t border-white/5 py-6 px-6">
            <div class="max-w-7xl mx-auto flex flex-col sm:flex-row items-center justify-between gap-4">
                <p class="text-gray-600 text-xs">&copy; 2026 NexGen Technology Inc. All rights reserved.</p>
                <div class="flex gap-6 text-xs text-gray-600">
                    <a href="#" class="hover:text-white transition-colors">Privacy Policy</a>
                    <a href="#" class="hover:text-white transition-colors">Terms of Service</a>
                    <a href="#" class="hover:text-white transition-colors">Cookie Policy</a>
                </div>
                <div class="flex items-center gap-2 text-xs text-gray-600">
                    <span class="w-2 h-2 rounded-full bg-green-500 animate-pulse"></span> All Systems Operational
                </div>
            </div>
        </div>
    </footer>
'@

$files = @(
    "index.html", "team.html", "projects.html", "pricing.html",
    "portfolio-wisdo.html", "portfolio-elias.html", "portfolio-maya.html", "portfolio-jordan.html"
)

foreach ($f in $files) {
    $content = Get-Content $f -Raw -Encoding UTF8

    # Strip any existing footer (match from <footer to end of it)
    $content = $content -replace '(?s)<footer[^>]*>.*?</footer>', ''

    # Strip any stray </body></html> at end
    $content = $content -replace '(?s)\s*</body>\s*</html>\s*$', ''

    # Append new footer + close tags
    $content = $content.TrimEnd() + "`r`n`r`n" + $richFooter.Trim() + "`r`n`r`n</body>`r`n</html>"

    $content | Set-Content $f -Encoding UTF8
    Write-Host "Done: $f"
}
Write-Host "All 8 pages updated with full footer!"
