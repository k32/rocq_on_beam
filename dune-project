(lang dune 3.23)
(using rocq 0.13)
(using directory-targets 0.1)
(cram enable)

(source (github k32/rocq_on_beam))
(license LGPL-2.1-only)
(authors "k32")
(maintainers "k32")

(package
  (name rocq_on_beam)
  (synopsis "Extraction of Rocq to Erlang")
  (depends
    ocaml
    (coq-libtx-storage (>= "0.2.3"))
    (rocq-prover (or (>= 9.4) (= "dev")))
    ;; For unglue tool:
    (eio (>= 1.5))
    (eio_main (>= 1.5))))

(generate_opam_files)
