#!/bin/bash
find . -type f -exec basename {} \; | sort | uniq -d
