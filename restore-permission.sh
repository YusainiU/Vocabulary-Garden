cd /var/www/words_garden

echo "=== Current file permissions ==="

namei -l vendor/symfony/polyfill-mbstring/bootstrap.php

echo
echo "=== Repair vendor group ownership ==="

sudo chgrp -R www-data vendor

echo
echo "=== Repair vendor directory permissions ==="

sudo find vendor -type d -exec chmod g+rx,g+s {} +

echo
echo "=== Repair vendor file permissions ==="

sudo find vendor -type f -exec chmod g+r {} +

echo
echo "=== Repair Laravel bootstrap cache permissions ==="

sudo chgrp -R www-data bootstrap/cache

sudo find bootstrap/cache -type d -exec chmod g+rwx,g+s {} +

sudo find bootstrap/cache -type f -exec chmod g+rw {} +

echo
echo "=== Verify PHP-FPM can load Composer ==="

sudo -u www-data php -r '
require "vendor/autoload.php";
echo "Composer autoload PASSED", PHP_EOL;
'

echo
echo "=== Verify Laravel as web server user ==="

sudo -u www-data php artisan about --only=environment
