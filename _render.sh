rm -rf _site
rm -rf _freeze
rm -rf *files

## local
quarto render
rsync -avch --delete --rsh=ssh _site/ stat:public_html/5915_2026/

## to github
quarto publish gh-pages



sed -i '' 's/k("a",{href:"#"})/k("a",{href:"#","aria-label":"Contents"})/g' ./_site/site_libs/revealjs/plugin/reveal-menu/menu.js
rsync -avh --delete --rsh=ssh _site/ stat:public_html/5915_2026/

sed -i '' -E 's|<th([^>]*)></th>|<td\1></td>|g' ./_site/week02b.html
sed -i '' -E 's|<th([^>]*)></th>|<td\1></td>|g' ./_site/week02b_slides.html
sed -i '' -E 's|<th([^>]*)></th>|<td\1></td>|g' ./_site/week05b.html
sed -i '' -E 's|<th([^>]*)></th>|<td\1></td>|g' ./_site/week05b_slides.html
sed -i '' -E 's|<th([^>]*)></th>|<td\1></td>|g' ./_site/week07b.html
sed -i '' -E 's|<th([^>]*)></th>|<td\1></td>|g' ./_site/week07b_slides.html
sed -i '' -E 's|<th([^>]*)></th>|<td\1></td>|g' ./_site/week08b.html
rsync -avh --delete --rsh=ssh _site/ stat:public_html/5915_2026/



grep "<th[^>]*></th>" _site/*.html > _test.txt

grep "<th[^>]*></th>" _test.txt
sed -i '' -E 's|<th([^>]*)></th>|<tr\1></tr>|g' _test.txt
cat _test.txt

rsync -avh --delete --rsh=ssh data/ stat:public_html/5915_2026/data/

#scp -r _site/* stat:public_html/5915_2024

# always executes code when ask for a specific file/folder
# quarto render



grep '<th class="gt_col_heading gt_columns_bottom_border gt_left" rowspan="1" colspan="1" scope="col" id="a::stub"></th>' _site/*.html
grep '<th id="a::stub" class="gt_col_heading gt_columns_bottom_border gt_left" data-quarto-table-cell-role="th" scope="col"></th>' _site/*.html
