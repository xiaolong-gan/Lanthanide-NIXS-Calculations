set terminal pngcairo size 1600,1200 font "Arial,14"
set output "Nd3_D4h_vs_NoCF.png"
set multiplot layout 2,1 title "Nd3+ N_4,5 XRS, q = 9.0 A^-1: D4h six-parameter CF vs NoCF" font "Arial,16"
set grid
set key top right
set xlabel "E (eV)"
set ylabel "Intensity per initial state (arb. units)"
plot "Nd3_D4h_vs_NoCF.dat" using 1:3 title "NoCF (avg over npsi=10)" with lines lw 3 lc rgb "#1F77B4", "" using 1:2 title "D4h (npsi=2)" with lines lw 3 dt 2 lc rgb "#D62728"
set xrange [16.642:19.842]
unset title
set key top left
set label 1 "main peak zoom" at graph 0.02, graph 0.92 font "Arial,12"
plot "Nd3_D4h_vs_NoCF.dat" using 1:3 notitle with lines lw 3 lc rgb "#1F77B4", "" using 1:2 notitle with lines lw 3 dt 2 lc rgb "#D62728"
unset multiplot
