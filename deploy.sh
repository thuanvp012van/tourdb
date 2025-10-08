ssh -i ./gitlab_ci_deploy_key -o StrictHostKeyChecking=no root@42.96.58.239 "
    cd /var/www/tourdb-new
    git restore modules/
    git restore core/
    git restore .env
    git restore .env.production
    git restore composer.lock
    git restore xml_exchange_rate_vcb.xml
    git pull origin develop
    rm -rf vendor && rm composer.lock && composer i
    mv .env.production .env
    chown -R www-data:www-data ./
    systemctl restart tourdb.service
"