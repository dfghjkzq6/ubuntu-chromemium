#!/bin/bash
cd ~/chromium
pm2 start npx --name chromium -- playwright launch-server --browser=chromium --config=server-config.json
pm2 save
