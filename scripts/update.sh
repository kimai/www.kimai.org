#!/usr/bin/env bash

SCRIPT_PATH=scripts

echo '=== Update bundle changelogs ==='
php ${SCRIPT_PATH}/update-bundles.php
echo '=== Update customer numbers ==='
php ${SCRIPT_PATH}/update-customer-map.php
echo '=== Update cloud plans ==='
php ${SCRIPT_PATH}/update-plans.php
echo '=== Fetch Roadmap Items ==='
php ${SCRIPT_PATH}/update-roadmap.php
echo '=== Update Search Index ==='
exec ${SCRIPT_PATH}/build-search-index.sh
echo '=== Generate World Map ==='
exec ${SCRIPT_PATH}/generate-world-map.sh
