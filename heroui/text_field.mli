(** HeroUI's TextField: Kobalte's [TextField.Root], a field's [<div>], with
    HeroUI's classes from {!Styles.TextField}, and the parts inside it as
    Kobalte's: its {!Label} names its {!Input} or {!Text_area}, its
    {!Description} describes it, and its {!Field_error} shows while it is
    invalid. It keeps its value, controlled or its own, and declares its state
    as React Aria writes it -- disabled, invalid, read-only, required, and the
    focus within it.

    Its page, with its examples:
    [$(opam var solidtype-heroui:doc)/pages/heroui/text-field.md].

    {[
      <Text_field name="email" is_required=true>
        <Label>"Email"</Label>
        <Input type_=`email placeholder="ada@example.org" />
        <Description>"We'll never share it."</Description>
        <Field_error>"Enter a valid email."</Field_error>
      </Text_field>
    ]}

    Kobalte writes its own state on each part too -- [data-valid],
    [data-required] and the rest, present and empty -- which HeroUI's styles,
    reading React Aria's ["true"], pass over; and gives the field's [<div>] the
    [group] role, and its input [aria-required] and [aria-disabled] beside the
    native [required] and [disabled]. *)

module S := Solidtype.Solid
module Jsx := Solidtype.Jsx

type field = {
  variant : [ `primary | `secondary ] option S.accessor;
  disabled : bool S.accessor;
  invalid : bool S.accessor;
  read_only : bool S.accessor;
  required : bool S.accessor;
}
(** What a field's parts read of it: the variant its input takes where it sets
    none, and its state. *)

module Context : sig
  module Provider : sig
    module Props : sig
      val check :
        value:field Solidtype.Check.value ->
        ?children:('f, [ `elements ]) Solidtype.Check.children ->
        unit ->
        unit
    end

    val component : unit Jsx.component
  end

  val use : unit -> field option
end

type state = {
  is_disabled : bool S.accessor;
  is_invalid : bool S.accessor;
  is_read_only : bool S.accessor;
  is_required : bool S.accessor;
}
(** What its children are drawn of, given as a function, as HeroUI's render
    props are, each read where Solid tracks it. *)

module Props : sig
  type t

  val check :
    ?variant:[ `primary | `secondary ] Solidtype.Check.value ->
    ?full_width:bool Solidtype.Check.value ->
    ?value:string Solidtype.Check.value ->
    ?default_value:string Solidtype.Check.value ->
    ?on_change:(string -> unit) ->
    ?is_required:bool Solidtype.Check.value ->
    ?is_invalid:bool Solidtype.Check.value ->
    ?is_disabled:bool Solidtype.Check.value ->
    ?is_read_only:bool Solidtype.Check.value ->
    ?name:string Solidtype.Check.value ->
    ?class_:string Solidtype.Check.value ->
    ?on_blur:(Dom.focusEvent -> unit) ->
    ?on_focus_out:(Dom.focusEvent -> unit) ->
    ?ref:(Dom.htmlDivElement -> unit) ->
    children:
      (state -> Jsx.element, [ `elements | `render ]) Solidtype.Check.children ->
    ?as_:(Solidtype.Html.Div.props -> state -> Jsx.element) ->
    ?props:t S.rest ->
    (unit -> unit) Solidtype.Html.Div.check
end

val make : Props.t -> Jsx.element
val component : Props.t Jsx.component
