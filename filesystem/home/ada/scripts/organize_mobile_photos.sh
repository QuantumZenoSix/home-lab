#!/usr/bin/env bash
PUSH_URL=$(cat ~/scripts/.env_organize_mobile_photos | xargs)

echo "[+] Convert .heic images to .png..."
cd /media/HDD-Seagate-1TB-Primary/Pictures/MobileUploads

for file in $(find ./  -iname "*.heic");
do
	filename=$(basename $file)
	filename=$(printf ${filename/.heic/})

	if [[ ! -f "$filename.png" ]];then

		heif-convert $file $filename.png

		if [[ $? -eq 0 ]]; then
			echo "Converted $file to .png"
		fi

	fi
done



echo "[+] Organizing files..."
cd /opt/phockup

/home/ada/.local/bin/uv run ./phockup.py /media/HDD-Seagate-1TB-Primary/Pictures/MobileUploads /media/HDD-Seagate-1TB-Primary/Pictures/Valenzuela\ Family\ Timelime/


if [[ $? -eq 0 ]];then
    curl -s -o /dev/null $PUSH_URL
fi
