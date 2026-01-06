#!/bin/sh

case "$1" in
    start)
        echo "Loading aesd char driver"
        cd /usr/bin
        if [ -x ./aesdchar_load ]; then
            ./aesdchar_load
        fi
        ;;
    stop)
        echo "Unloading aesd char driver"
        cd /usr/bin
        if [ -x ./aesdchar_unload ]; then
            ./aesdchar_unload
        fi
        ;;
    *)
        echo "Usage: $0 {start|stop}"
        exit 1
esac

exit 0