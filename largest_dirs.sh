#!/bin/bash
du -h "$HOME" 2>/dev/null | sort -hr | head -n 10
