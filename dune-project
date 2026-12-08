(lang dune 3.18)
(name solidtype)

(using melange 0.1)

(dialect
 (name mlx)
 (implementation
  (extension mlx)
  (merlin_reader mlx)
  (format
   (run ocamlformat-mlx --impl %{input-file}))
  (preprocess
   (run mlx-pp %{input-file}))))

(implicit_transitive_deps false)

(generate_opam_files true)

(maintainers "Hypha Technologies Ltd <dev@hyphatech.io>")

(authors "Hypha Technologies Ltd")

(license MIT)

(maintenance_intent "(latest)")

(source
 (github hyphatech/solidtype))

(package
 (name solidtype)
 (synopsis "SolidJS for modern OCaml")
 (description
  "Bindings to Solid for Melange, written in OCaml's JSX, where a signal given in place of its value does not compile. The JSX reaches the browser as the code Solid's own compiler emits for it.")
 (depends
  (ocaml
   (>= 5.5))
  (melange
   (>= 7.0.1-55))
  (mlx
   (>= 0.11))
  (ppx_solidtype
   (= :version))
  (melange-jest
   (and
    :with-test
    (>= 0.2.0)))
  ; The example's server, which its board is printed from and called
  ; against, its tasks kept in SQLite, and the server's tests of its
  ; routes, on a database migrated as rowtype-migrate migrates the
  ; board's.
  (spindle
   (and
    :with-test
    (>= 0.16.0)
    (< 0.17.0)))
  (spindle-http
   (and
    :with-test
    (>= 0.16.0)
    (< 0.17.0)))
  (spindle-sqlite
   (and
    :with-test
    (>= 0.16.0)
    (< 0.17.0)))
  (rowtype
   (and
    :with-test
    (>= 0.10.2)
    (< 0.11.0)))
  (rowtype-sqlite
   (and
    :with-test
    (>= 0.10.2)
    (< 0.11.0)))
  (rowtype-migrate
   (and
    :with-test
    (>= 0.10.2)
    (< 0.11.0)))
  (wiretype
   (and
    :with-test
    (>= 0.8.0)
    (< 0.9.0)))
  (ppx_wiretype
   (and
    :with-test
    (>= 0.8.0)
    (< 0.9.0)))
  (spindle-cli
   (and
    :with-test
    (>= 0.16.0)
    (< 0.17.0)))
  (alcotest
   (and
    :with-test
    (>= 1.9.1)))
  (eio_main
   (and
    :with-test
    (>= 1.6)))
  ; The documentation's reference, built by `make docs`.
  (odoc
   (and
    :with-dev-setup
    (>= 3.2.1)))
  (merlin
   (and
    :with-dev-setup
    (>= 5.6-504)))
  (ocaml-lsp-server
   (and
    :with-dev-setup
    (>= 1.25.0)))
  (ocamlformat
   (and
    :with-dev-setup
    (= 0.29.0)))
  (ocamlformat-mlx
   (and
    :with-dev-setup
    (= 0.29.0.1)))
  ; Merlin's reader for .mlx, which the mlx dialect above names.
  (ocamlmerlin-mlx
   (and
    :with-dev-setup
    (>= 0.11)))
  (hypha-litany
   (and
    :with-dev-setup
    (>= 1.6.0)
    (< 2.0.0)))))

(package
 (name solidtype-kobalte)
 (synopsis "Kobalte for solidtype: Solid's accessible components, typed")
 (description
  "Every component of Kobalte 0.13, part by part, its hooks and utilities, for OCaml front ends on Solid written with solidtype. Generated from Kobalte's own declarations.")
 (depends
  (ocaml
   (>= 5.5))
  (melange
   (>= 7.0.1-55))
  (solidtype
   (= :version))))

(package
 (name solidtype-headless)
 (synopsis
  "Components Kobalte lacks for solidtype, made as Kobalte makes its own")
 (description
  "Headless, accessible components that Kobalte 0.13 has none of, made of Kobalte's own hooks for OCaml front ends on Solid written with solidtype: their roles, keys and state, and no style, for a design system to dress.")
 (depends
  (ocaml
   (>= 5.5))
  (melange
   (>= 7.0.1-55))
  (solidtype
   (= :version))
  (solidtype-kobalte
   (= :version))
  (solidtype-internationalized-date
   (= :version))))

(package
 (name solidtype-heroui)
 (synopsis "HeroUI for solidtype: HeroUI's design on Kobalte's components")
 (description
  "HeroUI's components, ported by hand to solidtype on Kobalte: HeroUI's classes and the state its styles read, Kobalte's behaviour and accessibility.")
 (depends
  (ocaml
   (>= 5.5))
  (melange
   (>= 7.0.1-55))
  (solidtype
   (= :version))
  (solidtype-kobalte
   (= :version))
  (solidtype-headless
   (= :version))
  (solidtype-internationalized-date
   (= :version))
  (solidtype-gravity-icons
   (= :version))))

(package
 (name solidtype-rhp)
 (synopsis "Charts for solidtype: rhp's reactive plots of HTML, typed")
 (description
  "The charts of rhp 2.2, reactive HTML plots built on Solid, for OCaml front ends written with solidtype: generated from rhp's own declarations where a rule maps them whole, and ported by hand where none does.")
 (depends
  (ocaml
   (>= 5.5))
  (melange
   (>= 7.0.1-55))
  (solidtype
   (= :version))))

(package
 (name solidtype-internationalized-date)
 (synopsis
  "@internationalized/date for solidtype: dates, times and time zones, typed")
 (description
  "The dates of @internationalized/date 3, the values HeroUI's date components take: dates, times, date-times and zoned date-times, their calendars, arithmetic, time zones and formatting, for OCaml front ends compiled by Melange. Generated from its own declarations.")
 (depends
  (ocaml
   (>= 5.5))
  (melange
   (>= 7.0.1-55))))

(package
 (name solidtype-gravity-icons)
 (synopsis "Gravity UI's icons for solidtype, the icons HeroUI's examples draw")
 (description
  "Every icon of @gravity-ui/icons, the set HeroUI's examples draw, as a solidtype component of its own: generated from the package's SVG files.")
 (depends
  (ocaml
   (>= 5.5))
  (melange
   (>= 7.0.1-55))
  (solidtype
   (= :version))))

(package
 (name ppx_solidtype)
 (synopsis "The JSX lowering of solidtype: OCaml's JSX to Solid's")
 (description
  "Lowers each JSX element MLX parses into one call Solid's compiler is handed, with every dynamic attribute, child and prop a thunk.")
 (depends
  (ocaml
   (>= 5.5))
  (ppxlib
   (>= 0.36.0))
  (alcotest
   (and
    :with-test
    (>= 1.9.1)))))
