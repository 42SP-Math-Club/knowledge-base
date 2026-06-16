FROM debian:bookworm-slim

ENV DEBIAN_FRONTEND=nointeractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    make \
    pandoc \
    texlive-latex-base \
    texlive-latex-recommended \
    texlive-latex-extra \
    texlive-science \
    texlive-fonts-recommended \
    lmodern \
    inkscape \
    ca-certificates \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/* /usr/share/doc /usr/share/man

WORKDIR /data

CMD ["make"]
