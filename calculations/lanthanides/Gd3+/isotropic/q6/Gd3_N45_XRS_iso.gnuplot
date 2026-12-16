set terminal pngcairo size 1600,1000 font "Arial,14"
set output "Gd3_N45_XRS_iso.png"
set autoscale
set xtic auto
set ytic auto
set xlabel "E (eV)" font "Arial,14"
set ylabel "Intensity (arb. units)" font "Arial,14"
set grid
set key top right
set title "Gd N_4,5 XRS q = 6.0 A^-1" font "Arial,18"
plot "Gd3_N45_XRS_iso.dat" every ::5 using ($1+142.6):(-($3+$5+$7+$9+$11+$13+$15+$17)) title 'isotropic' with lines lw 3 lc rgb "#1F77B4"
