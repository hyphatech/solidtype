(** HeroUI's SwitchGroup: a [<div>] of {!Switch}es, with HeroUI's classes from
    {!Styles.SwitchGroup}, laid out vertically or horizontally. Each switch is
    its own; the group lays them out.

    Its documents, a page for each part:
    [$(opam var solidtype-heroui:doc)/llms.txt].

    {[
      <Switch_group>
        <Switch name="email">
          <Switch.Content>
            <Switch.Control><Switch.Thumb /></Switch.Control>
            "Email"
          </Switch.Content>
        </Switch>
      </Switch_group>
    ]}

    Kobalte has no switch group, and a group has no behaviour. *)

module S := Solidtype.Solid
module Jsx := Solidtype.Jsx

module Props : sig
  type t

  val check :
    ?orientation:[ `horizontal | `vertical ] Solidtype.Check.value ->
    ?class_:string Solidtype.Check.value ->
    children:(_, [ `elements ]) Solidtype.Check.children ->
    ?as_:(Solidtype.Html.Div.props -> Jsx.element) ->
    ?props:t S.rest ->
    (unit -> unit) Solidtype.Html.Div.check
end

val make : Props.t -> Jsx.element
val component : Props.t Jsx.component
