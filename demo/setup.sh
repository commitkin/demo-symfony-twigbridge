set -eu
php -r 'foreach (["dom", "intl", "zip"] as $extension) { if (!extension_loaded($extension)) { throw new RuntimeException("Missing $extension"); } }'
test -f vendor/symfony/form/Test/FormIntegrationTestCase.php
