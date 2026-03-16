FROM ubuntu:22.04

RUN apt update && apt install -y openssh-server sudo python3

RUN useradd -ms /bin/bash ansible
RUN echo 'ansible:ansible' | chpasswd
RUN adduser ansible sudo

RUN mkdir /var/run/sshd

EXPOSE 22

CMD ["/usr/sbin/sshd", "-D"]
