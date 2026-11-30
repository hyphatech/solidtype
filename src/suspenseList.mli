(** Solid's [SuspenseList]: the order in which the [Suspense]s inside it reveal.

    Its documents, a page for each part: [$(opam var solidtype:doc)/llms.txt].
*)

module Props : sig
  val check :
    reveal_order:[ `forwards | `backwards | `together ] Check.value ->
    ?tail:[ `collapsed | `hidden ] Check.value ->
    ?children:('f, [ `elements ]) Check.children ->
    unit ->
    unit
end

val component : unit Jsx.component
