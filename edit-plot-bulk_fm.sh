#!/bin/sh
p=2
T_min=0.5
T_max=1.5
n=1000
id='p='$p'-T_min='$T_min'-T_max='$T_max'-n='$n
plot='plot-bulk-'$id'.p'

echo '#!/bin/sh' > $plot
echo 'set term pdfcairo font "helvetica, 14" size 4, 4' >> $plot
echo 'set size square' >> $plot
echo 'set title "Bulk magnet. (p='$p', n='$n')"' >>$plot
echo 'set xlabel "T/J_0"' >> $plot
echo 'set ylabel "m"'>> $plot
echo 'set key noautotitle' >> $plot
echo 'set output "m-'$id'.pdf"' >> $plot
#echo 'set y2tics'>> $plot
#echo 'set y2tics nomirror'>> $plot
#echo 'set y2range [-2.:2]' >> $plot
#echo 'set y2label "{/Symbol l}"'>>$plot
#echo 'plot for [col=3:'$(($L+2))'] "magnet-'$id'.file" u 1:col w l t "l=".(col-2),\' >>$plot
#echo '      for [col=2:'$(($L+1))'] "eigenvalue-'$id'.file" u 1:col w l lc (col+4) dt 2 t "{/Symbol l} ".(col-1) axis x1y2,\' >>$plot
#echo '      0 lc 0 dt 3 axis x1y2' >> $plot
echo 'plot "m-'$id'.file" u 1:2 w l t "Spinod.", "" u 1:3 w l t "Thermo."' >> $plot
echo '      '  >> $plot
echo $plot

