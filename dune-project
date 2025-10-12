(lang dune 3.20)

(name collections)

(generate_opam_files true)

(source
 (github username/reponame))

(authors "rhdCode0x7C3")

(maintainers "rhdCode0x7C3")

(license MIT)

(documentation https://url/to/documentation)

(package
 (name collections)
 (synopsis "A simple todo list app for learning purposes")
 (depends ocaml (alcotest :with-test))
 (tags
  ("todo" "list" your project)))

; See the complete stanza docs at https://dune.readthedocs.io/en/stable/reference/dune-project/index.html
