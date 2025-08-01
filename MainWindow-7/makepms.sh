#!/bin/bash

for f in *.glade; do pmfile=`echo $f | cut -d. -f1`; 


echo "package $pmfile;" > "$pmfile.pm"; 

echo >> $pmfile.pm; 

echo "sub $pmfile" >> $pmfile.pm; 

echo "{" >> $pmfile.pm; 

echo "my \$string = '" >> $pmfile.pm; 

cat $f >> $pmfile.pm; 

echo "';" >> $pmfile.pm; 

echo "}" >> $pmfile.pm; 

echo "1;" >> $pmfile.pm; 

done
