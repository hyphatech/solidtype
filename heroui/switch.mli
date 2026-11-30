(** HeroUI's Switch: Kobalte's [Switch.Root], its [Label] and its [Input], in
    HeroUI's anatomy, with HeroUI's classes from {!Styles.Switch} and the state
    its styles read -- selected, disabled, hovered, pressed, focus-visible --
    declared as React Aria writes it. Its props are named as HeroUI's
    documentation names them.

    Its page, with its examples:
    [$(opam var solidtype-heroui:doc)/pages/heroui/switch.md].

    {[
      <Switch default_selected=true>
        <Switch.Content>
          <Switch.Control><Switch.Thumb /></Switch.Control>
          <Label>"Wi-Fi"</Label>
        </Switch.Content>
      </Switch>
    ]}

    A part is used inside a [Switch]: elsewhere it raises [Invalid_argument] as
    it is made. *)

module S := Solidtype.Solid
module Jsx := Solidtype.Jsx

type switch
(** What a switch's parts read of it, which its parts are given. *)

module Context : sig
  module Provider : sig
    module Props : sig
      val check :
        value:switch Solidtype.Check.value ->
        ?children:('f, [ `elements ]) Solidtype.Check.children ->
        unit ->
        unit
    end

    val component : unit Jsx.component
  end

  val use : unit -> switch option
end

(** The clickable label that holds the control and its {!Label}: Kobalte's
    [Switch.Label], the switch's input inside it.

    Raises [Invalid_argument] outside a [Switch]. *)
module Content : sig
  type state = {
    is_selected : bool S.accessor;
    is_hovered : bool S.accessor;
    is_pressed : bool S.accessor;
    is_focused : bool S.accessor;
    is_focus_visible : bool S.accessor;
    is_disabled : bool S.accessor;
    is_read_only : bool S.accessor;
    is_invalid : bool S.accessor;
    is_required : bool S.accessor;
  }
  (** What its children are drawn of, given as a function, as HeroUI's render
      props are, each read where Solid tracks it. *)

  module Props : sig
    type t

    val check :
      ?class_:string Solidtype.Check.value ->
      children:
        (state -> Jsx.element, [ `elements | `render ]) Solidtype.Check.children ->
      ?as_:(Solidtype.Html.Label.props -> state -> Jsx.element) ->
      ?props:t S.rest ->
      (unit -> unit) Solidtype.Html.Label.check
  end

  val make : Props.t -> Jsx.element
  val component : Props.t Jsx.component
end

(** The track the thumb moves along.

    Raises [Invalid_argument] outside a [Switch]. *)
module Control : sig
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

(** The thumb, and what it is given to hold, an {!Icon}.

    Raises [Invalid_argument] outside a [Switch]. *)
module Thumb : sig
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
end

(** An icon in the thumb, sized and coloured as HeroUI's.

    Raises [Invalid_argument] outside a [Switch]. *)
module Icon : sig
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
end

type state = {
  is_selected : bool S.accessor;
  is_disabled : bool S.accessor;
  is_read_only : bool S.accessor;
  is_invalid : bool S.accessor;
  is_required : bool S.accessor;
}
(** What a switch's children are drawn of, given as a function, as HeroUI's
    render props are, each read where Solid tracks it. *)

module Props : sig
  type t

  val check :
    ?size:[ `lg | `md | `sm ] Solidtype.Check.value ->
    ?is_selected:bool Solidtype.Check.value ->
    ?default_selected:bool Solidtype.Check.value ->
    ?on_change:(bool -> unit) ->
    ?is_disabled:bool Solidtype.Check.value ->
    ?is_invalid:bool Solidtype.Check.value ->
    ?is_read_only:bool Solidtype.Check.value ->
    ?is_required:bool Solidtype.Check.value ->
    ?name:string Solidtype.Check.value ->
    ?value:string Solidtype.Check.value ->
    ?aria_label:string Solidtype.Check.value ->
    ?class_:string Solidtype.Check.value ->
    ?on_blur:(Dom.focusEvent -> unit) ->
    ?ref:(Dom.htmlDivElement -> unit) ->
    ?on_focus_out:(Dom.focusEvent -> unit) ->
    children:
      (state -> Jsx.element, [ `elements | `render ]) Solidtype.Check.children ->
    ?as_:(Solidtype.Html.Div.props -> state -> Jsx.element) ->
    ?props:t S.rest ->
    (unit -> unit) Solidtype.Html.Div.check
end

val make : Props.t -> Jsx.element
val component : Props.t Jsx.component
