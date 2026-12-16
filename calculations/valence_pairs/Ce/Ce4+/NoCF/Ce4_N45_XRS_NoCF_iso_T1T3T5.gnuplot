set terminal pngcairo size 1600,1000 font "Arial,14"
set output "Ce4_N45_XRS_NoCF_iso_T1T3T5.png"
set autoscale
set xlabel "E (eV)" font "Arial,14"
set ylabel "Intensity (arb. units)" font "Arial,14"
set title "Ce4+ NoCF N_{4,5} XRS: T1/T3/T5 separation" font "Arial,18"
set grid
set key top right
plot "Ce4_N45_XRS_NoCF_iso_T1T3T5.dat" using 1:2 title 'T1 (dipole)' with lines lw 3 lc rgb "#FF0000", \
     "" using 1:3 title 'T3 (octupole)' with lines lw 3 lc rgb "#2CA02C", \
     "" using 1:4 title 'T5 (triakontadipole)' with lines lw 3 lc rgb "#1F77B4"
