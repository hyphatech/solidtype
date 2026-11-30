(** HeroUI's Chip: a short label for a status, a category or a choice, with
    HeroUI's classes from {!Styles.Chip}. Text it is given is its label's, as
    HeroUI's own wraps a string or a number.

    Its page, with its examples:
    [$(opam var solidtype-heroui:doc)/pages/heroui/chip.md].

    {[
      <Chip color=`success variant=`soft>"Shipped"</Chip>
    ]} *)

module S := Solidtype.Solid
module Jsx := Solidtype.Jsx

(** A chip's text, which a chip given text makes itself. *)
module Label : sig
  module Props : sig
    type t

    val check :
      ?class_:string Solidtype.Check.value ->
      children:(_, [ `elements ]) Solidtype.Check.children ->
      ?as_:(Solidtype.Html.Span.props -> Jsx.element) ->
      ?props:t S.rest ->
      (unit -> unit) Solidtype.Html.Span.check
  end

  val make : Props.t -> Jsx.element
  val component : Props.t Jsx.component
end

module Props : sig
  type t

  val check :
    ?color:
      [ `accent | `danger | `default | `success | `warning ]
      Solidtype.Check.value ->
    ?size:[ `lg | `md | `sm ] Solidtype.Check.value ->
    ?variant:[ `primary | `secondary | `soft | `tertiary ] Solidtype.Check.value ->
    ?class_:string Solidtype.Check.value ->
    children:(_, [ `elements ]) Solidtype.Check.children ->
    ?as_:(Solidtype.Html.Span.props -> Jsx.element) ->
    ?props:t S.rest ->
    (unit -> unit) Solidtype.Html.Span.check
end

val make : Props.t -> Jsx.element
val component : Props.t Jsx.component
