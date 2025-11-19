rm -rf _site

quarto render
sed -i '' 's/k("a",{href:"#"})/k("a",{href:"#","aria-label":"Contents"})/g' ./_site/site_libs/revealjs/plugin/reveal-menu/menu.js


rsync -avh --delete --rsh=ssh _site/ stat:public_html/5915_2025/

rsync -avh --delete --rsh=ssh data/ stat:public_html/5915_2025/data/

#scp -r _site/* stat:public_html/5915_2024

# always executes code when ask for a specific file/folder
# quarto render


