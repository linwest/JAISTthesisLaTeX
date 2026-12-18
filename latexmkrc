# For English user, set the compiler as "pdfLaTeX".
# For Japanese user, set the compiler as "LaTeX" (uses Unicode upLaTeX for modern TeX Live compatibility).

$latex = 'uplatex -synctex=1 -halt-on-error %O %S';
$bibtex = 'upbibtex %O %B';
$dvipdf = 'dvipdfmx %O -o %D %S';
$makeindex = 'upmendex %O -o %D %S';
$pdf_mode = 3;

# Support makeglossaries for both English (pdfLaTeX) and Japanese (upLaTeX)
add_cus_dep('sbl', 'sym', 0, 'makeglossaries');
add_cus_dep('acn', 'acr', 0, 'makeglossaries');
add_cus_dep('glo', 'gls', 0, 'makeglossaries');

sub makeglossaries {
   my ($base_name, $path) = fileparse( $_[0] );
   pushd $path;
   my $return = system('makeglossaries', $base_name);
   popd;
   return $return;
}