#!/bin/sh
p=2
T_min=0.5
T_max=1.5
n=1000
id='p='$p'-T_min='$T_min'-T_max='$T_max'-n='$n
jobfile='job-'$id'.sh'
echo '#!/bin/sh' > $jobfile
echo './bulk_fm '$p $T_min $T_max $n $id >> $jobfile
echo $jobfile
