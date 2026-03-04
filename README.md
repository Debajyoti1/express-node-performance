<!-- Docker build -->
docker build -t express-performance:latest .
<!-- Docker single core run -->
docker run -d --cpus="1.0" -p3001:3000 --cpuset-cpus="0" --cpu-shares=1024 express-performance
<!-- Docker dual core run -->
docker run -d --cpus="2.0" -p3001:3000 --cpuset-cpus="0,1" --cpu-shares=1024 express-performance
