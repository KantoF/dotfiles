#!/bin/bash
killall -q polybar
export POLYBAR_BLUR=1
polybar main &> /dev/null &
