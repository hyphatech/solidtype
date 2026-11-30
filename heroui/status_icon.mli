(** HeroUI's icon for each status -- info for the default and accent, success,
    warning, danger -- as an alert, a toast and an alert dialog draw it.

    Its documents, a page for each part:
    [$(opam var solidtype-heroui:doc)/llms.txt]. *)

module Jsx := Solidtype.Jsx

type status = [ `default | `accent | `success | `warning | `danger ]

val svg : slot:string -> (unit -> status) -> Jsx.element
(** [svg ~slot status] is the icon of [status ()], hidden from a reader, its
    [data-slot] [slot]. *)
