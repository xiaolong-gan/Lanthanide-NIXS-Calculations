set terminal pngcairo size 1600,1200 font "Arial,14"
set output "Nd3_Td_vs_NoCF.png"
set multiplot layout 2,1 title "Nd3+ N_4,5 XRS, q = 9.0 A^-1: Td CF (tenDq=0.1) vs NoCF" font "Arial,16"
set grid
set key top right
set xlabel "E (eV)"
set ylabel "Intensity per initial state (arb. units)"
plot "Nd3_Td_vs_NoCF.dat" using 1:3 title "NoCF (avg over npsi=10)" with lines lw 3 lc rgb "#1F77B4", "" using 1:2 title "Td (npsi=2)" with lines lw 3 dt 2 lc rgb "#D62728"
set xrange [16.750:19.950]
unset title
set key top left
set label 1 "main peak zoom" at graph 0.02, graph 0.92 font "Arial,12"
set label 2 "NoCF peak 18.215 eV / Td peak 18.350 eV" at graph 0.02, graph 0.86 font "Arial,11"
set label 3 "Delta E = +0.135 eV (+1092 cm^-1)" at graph 0.02, graph 0.80 font "Arial,11"
set arrow 1 from 18.215, graph 0 to 18.215, graph 1 nohead lw 1 lc rgb "#1F77B4"
set arrow 2 from 18.350, graph 0 to 18.350, graph 1 nohead lw 1 lc rgb "#D62728"
plot "Nd3_Td_vs_NoCF.dat" using 1:3 notitle with lines lw 3 lc rgb "#1F77B4", "" using 1:2 notitle with lines lw 3 dt 2 lc rgb "#D62728"
unset multiplot
