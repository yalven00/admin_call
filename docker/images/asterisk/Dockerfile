FROM debian
EXPOSE 10100-10300/udp 8088 8089 5038

RUN apt update -y && apt install -y wget patch less vim odbc-postgresql
RUN wget https://downloads.asterisk.org/pub/telephony/asterisk/old-releases/asterisk-20.0.0.tar.gz
RUN tar -xzpf asterisk-20.0.0.tar.gz
COPY images/asterisk/asterisk-20-label.patch .
WORKDIR asterisk-20.0.0
RUN patch ./bridges/bridge_softmix.c < ../asterisk-20-label.patch
RUN ./contrib/scripts/install_prereq install
RUN ./configure && make && make install
RUN make samples
WORKDIR /etc/asterisk

RUN mkdir keys
COPY images/asterisk/config/*.conf ./
COPY keys/* keys/
COPY images/asterisk/etc/* /etc/

CMD /usr/sbin/asterisk -fvvvvv
