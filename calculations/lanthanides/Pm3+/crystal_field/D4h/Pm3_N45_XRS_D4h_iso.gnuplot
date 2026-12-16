set terminal pngcairo size 1600,1000 font "Arial,14"
set output "Pm3_N45_XRS_D4h_iso.png"
set autoscale
set xtic auto
set ytic auto
set xlabel "E (eV)" font "Arial,14"
set ylabel "Intensity (arb. units)" font "Arial,14"
set title "Pm3+ N_4,5 XRS (D4h, tenDq = 1) q = 9.0 A^-1" font "Arial,18"
set grid
set key top right
plot "Pm3_N45_XRS_D4h_iso.dat" every ::5 using ($1):(-($3+$5+$7+$9+$11+$13+$15+$17+$19+$21+$23+$25+$27+$29+$31+$33+$35+$37+$39+$41+$43+$45+$47+$49+$51+$53+$55+$57+$59+$61+$63+$65+$67+$69+$71+$73+$75+$77+$79+$81+$83+$85)) title 'isotropic' with lines lw 3 lc rgb "#1F77B4"
