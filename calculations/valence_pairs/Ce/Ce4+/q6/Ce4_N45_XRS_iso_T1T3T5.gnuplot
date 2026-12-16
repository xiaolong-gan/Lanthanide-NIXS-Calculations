set terminal pngcairo size 1600,1000 font "Arial,14"
set output "Ce4_N45_XRS_iso_T1T3T5.png"
set autoscale
set xtic auto
set ytic auto
set xlabel "E (eV)" font "Arial,14"
set ylabel "Intensity (arb. units)" font "Arial,14"
set grid
set key top right
plot "Ce4_N45_XRS_iso_T1T3T5.dat" using 1:2 title "T1" with lines lw 3 lc rgb "#E50000",\
     "Ce4_N45_XRS_iso_T1T3T5.dat" using 1:3 title "T3" with lines lw 3 lc rgb "#00A000",\
     "Ce4_N45_XRS_iso_T1T3T5.dat" using 1:4 title "T5" with lines lw 3 lc rgb "#1F77B4"
