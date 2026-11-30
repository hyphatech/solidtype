(** HeroUI's CloseButton: Kobalte's [Button.Root], a native [<button>] named
    "Close", with HeroUI's classes from {!Styles.CloseButton} and the state its
    styles read -- hovered, pressed, focused, focus-visible, disabled -- kept by
    {!Interaction} as React Aria keeps it. It draws HeroUI's cross, or the
    children it is given. Its props are named as HeroUI's documentation names
    them, but for [on_click], a click as Kobalte gives it, where HeroUI's is
    [onPress].

    Its page, with its examples:
    [$(opam var solidtype-heroui:doc)/pages/heroui/close-button.md].

    {[
      <Close_button on_click=(fun _ -> close ()) />
    ]} *)

module S := Solidtype.Solid
module Jsx := Solidtype.Jsx

(** HeroUI's cross: the [<svg>] a close button draws where it is given no
    children, for a part that is a close button of its own. *)
module Icon : sig
  module Props : sig
    type t

    val check :
      ?as_:(Solidtype.Html.Svg.props -> Jsx.element) ->
      ?props:t S.rest ->
      (unit -> unit) Solidtype.Html.Svg.check
  end

  val make : Props.t -> Jsx.element
  val component : Props.t Jsx.component
end

type state = {
  is_hovered : bool S.accessor;
  is_pressed : bool S.accessor;
  is_focused : bool S.accessor;
  is_focus_visible : bool S.accessor;
  is_disabled : bool S.accessor;
}
(** What a close button's children are drawn of, given as a function, as
    HeroUI's render props are, each read where Solid tracks it. A function draws
    the cross itself where it wants it, {!Icon}. *)

module Props : sig
  type t

  val check :
    ?variant:[ `default ] Solidtype.Check.value ->
    ?is_disabled:bool Solidtype.Check.value ->
    ?aria_label:string Solidtype.Check.value ->
    ?class_:string Solidtype.Check.value ->
    ?on_click:(Dom.mouseEvent -> unit) ->
    ?ref:(Dom.htmlButtonElement -> unit) ->
    ?children:
      (state -> Jsx.element, [ `elements | `render ]) Solidtype.Check.children ->
    ?as_:(Solidtype.Html.Button.props -> state -> Jsx.element) ->
    ?props:t S.rest ->
    (unit -> unit) Solidtype.Html.Button.check
end

val make : Props.t -> Jsx.element
val component : Props.t Jsx.component
