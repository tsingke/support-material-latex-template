# latexmk -xelatex main.tex 或直接 latexmk
$pdf_mode = 5;
$xelatex = 'xelatex -interaction=nonstopmode -halt-on-error -synctex=1 %O %S';
