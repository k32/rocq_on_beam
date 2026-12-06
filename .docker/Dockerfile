FROM debian:13

RUN apt-get update && apt-get install --no-install-recommends -y \
    ca-certificates \
    opam git pkg-config libgmp-ocaml-dev \
    python3 python-is-python3 graphviz \
    rebar3

RUN useradd -ms /bin/bash user

USER 1000:1000
WORKDIR /home/user

RUN opam init --disable-sandboxing && \
    opam switch create 5.5.0

RUN echo 'eval $(opam env)' >> /home/user/.bashrc

RUN opam install -y dune ocamlfind zarith eio eio_main

RUN git clone https://github.com/rocq-prover/rocq.git && \
    cd rocq && \
    git checkout 4e253cd

RUN git clone https://github.com/rocq-prover/stdlib.git && \
    cd stdlib && \
    git checkout 9657c75

RUN eval $(opam env) && \
    cd rocq && \
    make dunestrap && \
    dune build -p rocq-runtime,coq-core,rocq-core && \
    dune install rocq-runtime coq-core rocq-core && \
    dune clean

RUN eval $(opam env) && \
    cd stdlib && \
    dune build && \
    dune install && \
    dune clean
