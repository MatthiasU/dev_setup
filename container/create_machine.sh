container build --tag local/dev-ubuntu:24.04 container/

container run -d --name linux \
  --volume "$(pwd)/setup":/home/dev/setup \
  local/dev-ubuntu:24.04 sleep infinity
