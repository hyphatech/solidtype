(** Solid's [ErrorBoundary]: its children, or, once one of them raised, its
    fallback, given the exception -- an OCaml one as it was raised, a value
    JavaScript threw as [Js.Exn.Error] -- and what renders the children again.

    Its documents, a page for each part: [$(opam var solidtype:doc)/llms.txt].
*)

module Props : sig
  type t

  val check :
    fallback:(exn -> (unit -> unit) -> Jsx.element) ->
    children:('f, [ `elements ]) Check.children ->
    ?props:t Solid.rest ->
    unit ->
    unit
end

val make : Props.t -> Jsx.element
val component : Props.t Jsx.component
