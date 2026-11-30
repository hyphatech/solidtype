(** HeroUI's Surface: a [<div>] with HeroUI's classes from {!Styles.Surface},
    the background a part of a page stands on. It gives what is inside it its
    variant, by {!Context}, which HeroUI's Card, Alert, Accordion and overlays
    give too, so a part can choose the colours that stand out on it.

    Its page, with its examples:
    [$(opam var solidtype-heroui:doc)/pages/heroui/surface.md].

    {[
      <Surface variant=`secondary class_="rounded-3xl p-6">
        <p>"On a secondary surface"</p>
      </Surface>
    ]}

    Kobalte has no surface, and a surface has no behaviour. *)

module S := Solidtype.Solid
module Jsx := Solidtype.Jsx

type variant = [ `default | `secondary | `tertiary | `transparent ]

(** The variant of the surface a part is inside, if any, read as it changes. *)
module Context : sig
  module Provider : sig
    module Props : sig
      val check :
        value:variant S.accessor Solidtype.Check.value ->
        ?children:('f, [ `elements ]) Solidtype.Check.children ->
        unit ->
        unit
    end

    val component : unit Jsx.component
  end

  val use : unit -> variant S.accessor option
end

module Props : sig
  type t

  val check :
    ?variant:variant Solidtype.Check.value ->
    ?class_:string Solidtype.Check.value ->
    children:(_, [ `elements ]) Solidtype.Check.children ->
    ?as_:(Solidtype.Html.Div.props -> Jsx.element) ->
    ?props:t S.rest ->
    (unit -> unit) Solidtype.Html.Div.check
end

val make : Props.t -> Jsx.element
val component : Props.t Jsx.component
