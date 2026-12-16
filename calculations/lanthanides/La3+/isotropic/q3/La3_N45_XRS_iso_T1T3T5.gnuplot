set terminal pngcairo size 1600,1000 font "Arial,14"
set output "La3_N45_XRS_iso_T1T3T5.png"
set autoscale
set xtic auto
set ytic auto
set xlabel "E (eV)" font "Arial,14"
set ylabel "Intensity (arb. units)" font "Arial,14"
set grid
set key top right
plot "La3_N45_XRS_iso_T1T3T5.dat" using ($1+105.3):2 title "T1 (dipole)"          with lines lw 3 lc rgb "#FF0000",\
     "La3_N45_XRS_iso_T1T3T5.dat" using ($1+105.3):3 title "T3 (octupole)"        with lines lw 3 lc rgb "#2CA02C",\
     "La3_N45_XRS_iso_T1T3T5.dat" using ($1+105.3):4 title "T5 (triakontadipole)" with lines lw 3 lc rgb "#1F77B4"
