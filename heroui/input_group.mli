(** HeroUI's InputGroup: an {!Input} or a {!Text_area} with what goes before and
    after it, in a [<div role="group">], with HeroUI's classes from
    {!Styles.InputGroup}. A click on the group but on its input gives the input
    the focus. Inside a {!Text_field}, its input is the field's, which the
    field's label names, and it takes the field's variant where it sets none.

    Its page, with its examples:
    [$(opam var solidtype-heroui:doc)/pages/heroui/input-group.md].

    {[
      <Input_group>
        <Input_group.Prefix>"https://"</Input_group.Prefix>
        <Input_group.Input aria_label="Site" placeholder="heroui" />
        <Input_group.Suffix>".com"</Input_group.Suffix>
      </Input_group>
    ]}

    Kobalte has no group; its input is Kobalte's inside a field, as {!Input}'s
    is. A part is used inside an [Input_group]: elsewhere it raises
    [Invalid_argument] as it is made. *)

module S := Solidtype.Solid
module Jsx := Solidtype.Jsx

(** What goes before the input: a [<div>]. *)
module Prefix : sig
  module Props : sig
    type t

    val check :
      ?class_:string Solidtype.Check.value ->
      children:(_, [ `elements ]) Solidtype.Check.children ->
      ?as_:(Solidtype.Html.Div.props -> Jsx.element) ->
      ?props:t S.rest ->
      (unit -> unit) Solidtype.Html.Div.check
  end

  val make : Props.t -> Jsx.element
  val component : Props.t Jsx.component
end

(** What goes after the input: a [<div>]. *)
module Suffix : sig
  module Props : sig
    type t

    val check :
      ?class_:string Solidtype.Check.value ->
      children:(_, [ `elements ]) Solidtype.Check.children ->
      ?as_:(Solidtype.Html.Div.props -> Jsx.element) ->
      ?props:t S.rest ->
      (unit -> unit) Solidtype.Html.Div.check
  end

  val make : Props.t -> Jsx.element
  val component : Props.t Jsx.component
end

(** The group's input: an {!Input}, which takes every attribute an [<input>]
    takes. *)
module Input : sig
  module Props = Input.Props

  val make : Props.t -> Jsx.element
  val component : Props.t Jsx.component
end

(** The group's text area: a {!Text_area}, which takes every attribute a
    [<textarea>] takes. *)
module Text_area : sig
  module Props = Text_area.Props

  val make : Props.t -> Jsx.element
  val component : Props.t Jsx.component
end

type state = {
  is_hovered : bool S.accessor;
  is_focus_within : bool S.accessor;
  is_focus_visible : bool S.accessor;
  is_disabled : bool S.accessor;
  is_invalid : bool S.accessor;
}
(** What its children are drawn of, given as a function, as HeroUI's render
    props are, each read where Solid tracks it. *)

module Props : sig
  type t

  val check :
    ?variant:[ `primary | `secondary ] Solidtype.Check.value ->
    ?full_width:bool Solidtype.Check.value ->
    ?is_disabled:bool Solidtype.Check.value ->
    ?is_invalid:bool Solidtype.Check.value ->
    ?class_:string Solidtype.Check.value ->
    ?on_click:(Dom.mouseEvent -> unit) ->
    children:
      (state -> Jsx.element, [ `elements | `render ]) Solidtype.Check.children ->
    ?as_:(Solidtype.Html.Div.props -> state -> Jsx.element) ->
    ?props:t S.rest ->
    (unit -> unit) Solidtype.Html.Div.check
end

val make : Props.t -> Jsx.element
val component : Props.t Jsx.component
