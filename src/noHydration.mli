(** Solid's [NoHydration]: its children rendered on the server and never
    hydrated.

    Its documents, a page for each part: [$(opam var solidtype:doc)/llms.txt].
*)

module Props : sig
  val check : ?children:('f, [ `elements ]) Check.children -> unit -> unit
end

val component : unit Jsx.component
