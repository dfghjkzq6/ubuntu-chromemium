#!/bin/bash
case "$1" in
  start)   pm2 start npx --name chromium -- playwright launch-server --browser=chromium --config=server-config.json ;;
  stop)    pm2 stop chromium ;;
  restart) pm2 restart chromium ;;
  logs)    pm2 logs chromium --lines 20 ;;
  status)  pm2 status ;;
  *)       echo "Usage: ./manage.sh [start|stop|restart|logs|status]" ;;
esac
