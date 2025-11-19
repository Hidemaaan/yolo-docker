#!/bin/bash
URL="$1"

if [ -z "$URL" ]; then
  echo "이미지 URL을 인자로 넣어주세요."
  echo "예: docker run hidemaan2000/yolo https://example.com/image.jpg"
  exit 1
fi

echo "이미지 다운로드 중: $URL"
wget -O input.jpg "$URL"

echo "YOLOv3 객체 검출 실행 중..."
./darknet detector test cfg/coco.data cfg/yolov3.cfg yolov3.weights input.jpg -dont_show -ext_output

