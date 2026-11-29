FROM ubuntu:24.04
RUN apt-get update -qq && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends python3 libseccomp2 ca-certificates && rm -rf /var/lib/apt/lists/*
COPY linux_supervisor.py /opt/brk-runner/linux_supervisor.py
RUN chmod 0555 /opt/brk-runner/linux_supervisor.py
ENTRYPOINT ["/usr/bin/python3", "-I", "/opt/brk-runner/linux_supervisor.py"]
