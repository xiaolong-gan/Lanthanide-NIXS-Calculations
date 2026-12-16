set encoding utf8
set terminal pngcairo size 1000,780 font "Arial,15" lw 1.5
set border 15 lw 1.3 lc rgb "#000000"
set tics scale 0.0,0.0
set xtics 5 nomirror
set ytics nomirror
set xlabel "Energy loss (eV)" font "Arial,15"
set ylabel "Intensity (arb. units)" font "Arial,15"
set style line 1 lc rgb "#C00000" lw 2.3 dt 1
set style line 2 lc rgb "#E08000" lw 2.3 dt 1
set style line 3 lc rgb "#0033AA" lw 2.3 dt 1
set key top left inside noopaque samplen 2.4 spacing 1.12 font "Arial,14"
GMAX = 0
stats "Ce3_NoCF_XRS_001.dat" every ::5 using ($1):(-($3+$5+$7+$9+$11+$13)) nooutput
if (STATS_max_y > GMAX) GMAX = STATS_max_y
stats "Ce3_NoCF_XRS_100.dat" every ::5 using ($1):(-($3+$5+$7+$9+$11+$13)) nooutput
if (STATS_max_y > GMAX) GMAX = STATS_max_y
stats "Ce3_NoCF_XRS_110.dat" every ::5 using ($1):(-($3+$5+$7+$9+$11+$13)) nooutput
if (STATS_max_y > GMAX) GMAX = STATS_max_y
set output "Ce3_NoCF_XRS_aniso.png"
set xrange [-10:30]
set yrange [0:GMAX*1.09]
set title "No CF (free ion, anisotropic)" font "Arial,16" offset 0,-0.3
plot "Ce3_NoCF_XRS_110.dat" every ::5 using ($1):(-($3+$5+$7+$9+$11+$13)) with lines ls 1 title "q // [110]", "Ce3_NoCF_XRS_100.dat" every ::5 using ($1):(-($3+$5+$7+$9+$11+$13)) with lines ls 2 title "q // [100]", "Ce3_NoCF_XRS_001.dat" every ::5 using ($1):(-($3+$5+$7+$9+$11+$13)) with lines ls 3 title "q // [001]"
