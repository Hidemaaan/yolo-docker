# 1) 우분투 이미지 기반
FROM ubuntu:20.04

# 2) 필요한 패키지 설치
RUN apt-get update && apt-get install -y \
    git \
    build-essential \
    wget \
 && rm -rf /var/lib/apt/lists/*

# 3) 작업 폴더 설정
WORKDIR /app

# 4) Darknet 소스 코드 클론
RUN git clone https://github.com/pjreddie/darknet.git .

# 5) Darknet 컴파일
RUN make

# 6) YOLOv3 weight 파일 다운로드
RUN wget https://data.pjreddie.com/files/yolov3.weights

# 7) 우리가 만든 detect.sh 추가
COPY detect.sh /app/detect.sh
RUN chmod +x /app/detect.sh

# 8) 컨테이너가 실행될 때 detect.sh가 제일 먼저 실행되도록 설정
ENTRYPOINT ["/app/detect.sh"]


