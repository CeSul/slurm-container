#!/bin/bash

start_date=$(date "+%Y-%m-%d")
python3 create_slurm_jobs.py &>> outlog 
outfile=$(printf "/job-stats/sacct_%04d" $RUNID)
FAKETIME=$(date "+%Y-%m-%d %T" --date "+30 days") \
/opt/slurm/bin/sacct --starttime $start_date  \
--format=User,JobID,Submit,Start,End,TimelimitRaw,ElapsedRaw,ReqCPUS,ReqNodes,Account%15,Partition,QOS,ReqMem,ReqTRES \
-X -P -a > $outfile
cat /opt/slurm/etc/slurm.conf >${outfile_slurm}.conf


