set terminal pngcairo size 1400,900 font "Arial,14"
set output "Er3_N45_XRS_iso_tenDq1_T1T3T5.png"
set xlabel "E (eV)"
set ylabel "Intensity (arb. units)"
set title "Er N4,5 XRS q = 9.0 A^-1 (tenDq x1)" font "Arial,18"
set grid
set key top right
plot "Er3_N45_XRS_iso_tenDq1_T1T3T5.dat" every ::2 using 1:2 title "T1 (k=1)" with lines lw 2 lc rgb "#1F77B4", \
     "" every ::2 using 1:3 title "T3 (k=3)" with lines lw 2 lc rgb "#D62728", \
     "" every ::2 using 1:4 title "T5 (k=5)" with lines lw 2 lc rgb "#2CA02C", \
     "" every ::2 using 1:5 title "total" with lines lw 3 lc rgb "black"
