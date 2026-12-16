set terminal pngcairo size 1600,1000 font "Arial,14"
set output "Dy3_N45_XRS_iso_T1T3T5.png"
set autoscale
set xtic auto
set ytic auto
set xlabel "E (eV)" font "Arial,14"
set ylabel "Intensity (arb. units)" font "Arial,14"
set grid
set key top right
plot "Dy3_N45_XRS_iso_T1T3T5.dat" using ($1+153.6):2 title "T1 (dipole)"          with lines lw 3 lc rgb "#FF0000",\
     "Dy3_N45_XRS_iso_T1T3T5.dat" using ($1+153.6):3 title "T3 (octupole)"        with lines lw 3 lc rgb "#2CA02C",\
     "Dy3_N45_XRS_iso_T1T3T5.dat" using ($1+153.6):4 title "T5 (triakontadipole)" with lines lw 3 lc rgb "#1F77B4"
