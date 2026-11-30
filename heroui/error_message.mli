(** HeroUI's ErrorMessage: an error shown below a component that is not a form
    field, a {!Tag_group}'s, which the component is described by. It draws
    nothing outside one; a field's error is a {!Field_error}.

    Its page, with its examples:
    [$(opam var solidtype-heroui:doc)/pages/heroui/error-message.md].

    {[
      <Error_message>
        (if invalid () then "Pick at least one" else "")
      </Error_message>
    ]} *)

module S := Solidtype.Solid
module Jsx := Solidtype.Jsx

type slot =
  (unit -> string) -> unit S.rest -> (unit -> Jsx.element) -> Jsx.element
(** How an error renders below a component: given its classes, the rest of its
    props -- its [data-] attributes -- and its children, the element it is,
    which declares [data-slot="error-message"]. *)

(** The {!slot} a component gives the errors below it. *)
module Slot : sig
  module Provider : sig
    module Props : sig
      val check :
        value:slot Solidtype.Check.value ->
        ?children:('f, [ `elements ]) Solidtype.Check.children ->
        unit ->
        unit
    end

    val component : unit Jsx.component
  end

  val use : unit -> slot option
end

module Props : sig
  type t

  val check :
    ?class_:string Solidtype.Check.value ->
    ?children:(_, [ `elements ]) Solidtype.Check.children ->
    ?as_:(Solidtype.Html.Span.props -> Jsx.element) ->
    ?props:t S.rest ->
    (unit -> unit) Solidtype.Html.Span.check
end

val make : Props.t -> Jsx.element
val component : Props.t Jsx.component
