#!/bin/bash

DIRS=("logs" "configs" "scripts")

# 1. creating directories
for dir in "${DIRS[@]}"; do
  if [ -d "$dir" ]; then
    echo "Directory already exists: $dir"
  else
    mkdir "$dir"
    echo "Created directory: $dir"
  fi
done

# 2 & 3. creating files and adding sample content
if [ ! -f logs/system.log ]; then
  touch logs/system.log
  echo "System log initialized." > logs/system.log
fi

if [ ! -f configs/app.conf ]; then
  touch configs/app.conf
  echo "app_name=MyApp" > configs/app.conf
fi

if [ ! -f scripts/backup.sh ]; then
  touch scripts/backup.sh
  echo "#!/bin/bash" > scripts/backup.sh
  echo "echo 'Running backup...'" >> scripts/backup.sh
fi

# 4. setting permissions
chmod 644 logs/system.log      # rw-r--r--
chmod 444 configs/app.conf     # r--r--r--
chmod 755 scripts/backup.sh    # rwxr-xr-x

echo ""
echo "Setup complete!"
echo ""

# 5. displaying structure and permissions
echo "Directory Structure:"
find . | sort

echo ""
echo "Permissions Overview:"
ls -lR

