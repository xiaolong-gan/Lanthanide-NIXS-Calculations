set terminal pngcairo size 1600,1000 font "Arial,14"
set output "U5f1_O45_XRS_iso_T1T3T5.png"
set autoscale
set xtic auto
set ytic auto
set xlabel "E (eV)" font "Arial,14"
set ylabel "Intensity (arb. units)" font "Arial,14"
set grid
set key top right
plot "U5f1_O45_XRS_iso_T1T3T5.dat" using ($1+102.8):2 with lines lw 3 lc rgb "#FF0000",\
     "U5f1_O45_XRS_iso_T1T3T5.dat" using ($1+102.8):3 with lines lw 3 lc rgb "#2CA02C",\
     "U5f1_O45_XRS_iso_T1T3T5.dat" using ($1+102.8):4 with lines lw 3 lc rgb "#1F77B4"
