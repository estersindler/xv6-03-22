[22:40, 31/01/2026] אורה סינדלר: אני לא רואה ששלחת
[22:42, 31/01/2026] חנה איזנר אייזנר: FROM ubuntu:16.04

WORKDIR /xv6-01

# xv6 של הקורס מגיע כ-zip מקומי (מעלים לשורש ה-Codespace)
COPY xv6-01.zip /tmp/xv6-01.zip

RUN apt-get -qq update && \
    apt-get install -y --no-install-recommends \
        make \
        gcc-multilib \
        qemu-system-x86 \
        unzip \
    && unzip /tmp/xv6-01.zip -d /xv6-01 \
    && chmod +x /xv6-01/*.pl || true \
    && apt-get clean -qq && rm -rf /var/lib/apt/lists/* \
    && rm -rf /tmp/* /var/tmp/* \
    && rm -rf /usr/share/man/* /usr/share/doc/*

CMD ["/bin/bash"]
