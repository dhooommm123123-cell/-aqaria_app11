@echo off
cd /d C:\Users\prns-\Desktop\aqari_app
node _rewrite_all.js > _rewrite_log.txt 2>&1
echo BATCH_DONE
type _rewrite_log.txt
