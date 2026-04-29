#!/bin/bash

cd /home/frappe/frappe-bench/apps/test_app_ci_cd
git pull origin under_developing

cd /home/frappe/frappe-bench
bench --site ci_cd_site migrate
bench build
bench restart
