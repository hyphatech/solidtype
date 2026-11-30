(** Solid's [Dynamic]: a component chosen while the page runs, given its props
    as one value, [<Dynamic component=(pick ()) props />]. The props are
    required, typed by the component, so a prop the component needs is not left
    out unseen, as TSX's types refuse it too; a component that takes none is
    given [Props.make ()].

    Its documents, a page for each part: [$(opam var solidtype:doc)/llms.txt].
*)

module Props : sig
  val check :
    component:'props Jsx.component Check.value -> props:'props -> unit -> unit
end

val component : unit Jsx.component

(** An element whose tag is chosen while the page runs,
    [<Dynamic.Element component=(tag ()) class_="box">...</Dynamic.Element>]:
    its attributes are the ones every HTML element takes, {!Html.Element}'s, as
    TSX types a tag that is a string, and a spread,
    [props=(Props.others props)], the rest of a component's props. *)
module Element : sig
  module Props : sig
    val check :
      component:string Check.value ->
      ?props:'spread Solid.rest ->
      (?children:('f, [ `elements ]) Check.children -> unit -> unit)
      Html.Element.check
  end

  val component : unit Jsx.component
end

(** As {!Element}, drawn by a tag or a function, {!Jsx.drawn_as}: a part given
    [as_] whose tag is chosen as the page runs. *)
module Drawn : sig
  module Props : sig
    val check :
      component:Jsx.drawn Check.value ->
      ?props:'spread Solid.rest ->
      (?children:('f, [ `elements ]) Check.children -> unit -> unit)
      Html.Element.check
  end

  val component : unit Jsx.component
end

val create_dynamic : (unit -> 'props Jsx.component) -> 'props -> Jsx.element
(** [create_dynamic pick props], the function [Dynamic] is made of. *)
