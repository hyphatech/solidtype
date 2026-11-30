(** Solid's [Suspense]: its fallback while a resource read inside it is loading.

    Its documents, a page for each part: [$(opam var solidtype:doc)/llms.txt].
*)

module Props : sig
  val check :
    ?fallback:Jsx.element Check.value ->
    ?children:('f, [ `elements ]) Check.children ->
    unit ->
    unit
end

val component : unit Jsx.component
