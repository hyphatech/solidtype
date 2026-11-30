(** HeroUI's Table: a [<div>] with HeroUI's classes from {!Styles.Table} around
    a [<table role="grid">], {!Content}, its rows and cells moved through by the
    keys as React Aria's grid is. Kobalte has no table: its rows are a list of
    Kobalte's, made of {!Solidtype_kobalte.Selection}'s hooks, which focus a row
    and move between rows by the arrow keys, Home and End, Page Up and Page Down
    and typing; the port moves between a row's cells, and between a cell and the
    cell above or below it.

    Its page, with its examples:
    [$(opam var solidtype-heroui:doc)/pages/heroui/table.md].

    {[
      <Table>
        <Table.Scroll_container>
          <Table.Content aria_label="Team members">
            <Table.Header>
              <Table.Column is_row_header=true>"Name"</Table.Column>
              <Table.Column>"Role"</Table.Column>
            </Table.Header>
            <Table.Body>
              <For each=members>
                (fun m _ ->
                  <Table.Row id=m.id>
                    <Table.Cell>(Jsx.string m.name)</Table.Cell>
                    <Table.Cell>(Jsx.string m.role)</Table.Cell>
                  </Table.Row>)
              </For>
            </Table.Body>
          </Table.Content>
        </Table.Scroll_container>
      </Table>
    ]}

    Rows given by data are Solid's [For] inside {!Body}, as HeroUI's are its
    body's [items] and a render function. Inside a {!Virtualizer} given
    {!Virtualizer.val-table_layout}, HeroUI's [TableLayout], only the rows in
    view are drawn, each part a [<div>] placed as React Aria places it, the
    header kept over the rows as they scroll. A part is used inside a [Table],
    and a row's or a cell's inside a {!Content}: elsewhere it raises
    [Invalid_argument] as it is made. *)

module S := Solidtype.Solid
module Jsx := Solidtype.Jsx

type sort_descriptor = Solidtype_headless.Table.sort_descriptor = {
  column : string;
  direction : [ `ascending | `descending ];
}
(** How a table is sorted: by the column whose [id] is [column], one way or the
    other; the headless table's. *)

type reorder = Solidtype_headless.Table.reorder = {
  keys : string array;  (** The rows moved, in the order shown. *)
  target : string;  (** The row they land beside. *)
  position : [ `before | `after ];
}
(** Rows dropped where a drag let them go; the headless table's. *)

type reorder_messages = Solidtype_headless.Table.reorder_messages = {
  drag_item : string -> string;
  drag_selected_items : int -> string;
  drag_started : string;
  insert_before : string -> string;
  insert_between : string -> string -> string;
  insert_after : string -> string;
  drop_complete : string;
  drop_canceled : string;
}
(** What a drag tells a reader; the headless table's, React Aria's words by
    default, {!Solidtype_headless.Table.english}. *)

(** How wide a column is, in a {!Resizable_container}; the headless table's. *)
type column_size = Solidtype_headless.Table.column_size =
  | Pixels of float
  | Percent of float  (** Of the width the table is given. *)
  | Fraction of float
      (** A share of what the other columns leave, as CSS's [fr] is. *)

(** The [<div>] the table scrolls in, sideways, while the table and its footer
    stay as wide as their container. *)
module Scroll_container : sig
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

(** The [<div>] a table whose columns resize scrolls in, in place of a
    {!Scroll_container}: the table is laid out at a fixed width, each column as
    its [width], or [default_width] until it is resized, says, never narrower
    than its [min_width], 75 pixels by default, nor wider than its [max_width].
    A resize by a {!Column_resizer} calls [on_resize_start], then [on_resize] at
    each step and [on_resize_end], each with every column's size by its [id]. *)
module Resizable_container : sig
  module Props : sig
    type t

    val check :
      ?on_resize_start:((string * column_size) array -> unit) ->
      ?on_resize:((string * column_size) array -> unit) ->
      ?on_resize_end:((string * column_size) array -> unit) ->
      ?class_:string Solidtype.Check.value ->
      children:(_, [ `elements ]) Solidtype.Check.children ->
      ?as_:(Solidtype.Html.Div.props -> Jsx.element) ->
      ?props:t S.rest ->
      (unit -> unit) Solidtype.Html.Div.check
  end

  val make : Props.t -> Jsx.element
  val component : Props.t Jsx.component
end

(** The [<table role="grid">], named by [aria_label] or [aria_labelledby]: a
    page's Tab reaches its focused row, the first at first, and leaves it.

    Its rows are selected as [selection_mode] says, by Kobalte's list: none, one
    at a time, or many. Pressing a row, or Space or Enter on it, toggles it, or
    with [selection_behavior] [`replace] chooses it alone, Shift and the
    platform's key extending and adding, as Kobalte's list does. Its keys are
    [selected_keys] while it is given them, else those it keeps,
    [default_selected_keys] at first; each change calls [on_selection_change]
    with them. A row whose key [disabled_keys] holds is disabled, and
    [disallow_empty_selection] keeps one selected. It is sorted as
    [sort_descriptor] says, its rows' order the application's to follow:
    pressing a column that [allows_sorting], or Enter or Space on it, calls
    [on_sort_change] with it ascending, or turned if it was so sorted. A
    {!Checkbox} of [slot=`selection] in a row stands for its row, and in the
    {!Header} for every row.

    Given [tree_column], the [id] of a column, it is a [treegrid] whose rows
    hold rows: a {!Row} written inside another is drawn after it while it is
    expanded, indented a level in the tree column. Its keys expanded are
    [expanded_keys] while it is given them, else those it keeps,
    [default_expanded_keys] at first; each change calls [on_expanded_change]
    with them. A {!Button} of [slot=`chevron] in a row expands and collapses it,
    as do the arrow forward and back on the row.

    A row's action runs its own [on_action], then [on_row_action] given its key,
    as {!Solidtype_headless.Table.Row} runs one.

    Given [on_reorder], its rows are dragged by a {!Button} of [slot=`drag] in
    each, by the keys or a pointer, and dropped beside a row of the same parent,
    as {!Solidtype_headless.Table.Drag_handle} drags them; a dragged row is
    [data-dragging], and the row a drop would land beside [data-drop-position],
    ["before"] or ["after"] it. *)
module Content : sig
  module Props : sig
    type t

    val check :
      ?aria_label:string Solidtype.Check.value ->
      ?aria_labelledby:string Solidtype.Check.value ->
      ?selection_mode:[ `none | `single | `multiple ] Solidtype.Check.value ->
      ?selection_behavior:[ `toggle | `replace ] Solidtype.Check.value ->
      ?selected_keys:string array Solidtype.Check.value ->
      ?default_selected_keys:string array Solidtype.Check.value ->
      ?on_selection_change:(string array -> unit) ->
      ?disabled_keys:string array Solidtype.Check.value ->
      ?disallow_empty_selection:bool Solidtype.Check.value ->
      ?sort_descriptor:sort_descriptor Solidtype.Check.value ->
      ?on_sort_change:(sort_descriptor -> unit) ->
      ?tree_column:string Solidtype.Check.value ->
      ?expanded_keys:string array Solidtype.Check.value ->
      ?default_expanded_keys:string array Solidtype.Check.value ->
      ?on_expanded_change:(string array -> unit) ->
      ?on_row_action:(string -> unit) ->
      ?on_reorder:(reorder -> unit) ->
      ?sticky_header:bool Solidtype.Check.value ->
      ?reorder_messages:reorder_messages Solidtype.Check.value ->
      ?class_:string Solidtype.Check.value ->
      children:(_, [ `elements ]) Solidtype.Check.children ->
      ?as_:(Solidtype.Html.Table.props -> Jsx.element) ->
      ?props:t S.rest ->
      (unit -> unit) Solidtype.Html.Table.check
  end

  val make : Props.t -> Jsx.element
  val component : Props.t Jsx.component
end

(** The [<thead>], its one row of {!Column}s. *)
module Header : sig
  module Props : sig
    type t

    val check :
      ?class_:string Solidtype.Check.value ->
      children:(_, [ `elements ]) Solidtype.Check.children ->
      ?as_:(Solidtype.Html.Thead.props -> Jsx.element) ->
      ?props:t S.rest ->
      (unit -> unit) Solidtype.Html.Thead.check
  end

  val make : Props.t -> Jsx.element
  val component : Props.t Jsx.component
end

(** A column's header, a [<th role="columnheader">], its [id] the column a sort
    names. The column whose [is_row_header] names each row, its cells
    [rowheader]s. In a {!Resizable_container} it is as wide as [width] says,
    else [default_width] until resized, within [min_width] and [max_width]. It
    declares [data-allows-sorting], [data-hovered] and [data-focus-visible]. One
    [pinned] to the table's [`start] or [`end_] stays in view as the others
    scroll beneath it, its header and cells [data-pinned], as
    {!Solidtype_headless.Table.Column}'s are, opaque over the columns beneath
    them, a line at a side's edge while content passes beneath it: HeroUI's
    stylesheet draws none of it, and the port's own, [heroui/table.css], in the
    plugin's [heroui-extras.css], does. *)
module Column : sig
  type state = {
    is_hovered : bool S.accessor;
    is_pressed : bool S.accessor;
    is_focused : bool S.accessor;
    is_focus_visible : bool S.accessor;
    allows_sorting : bool S.accessor;
    sort_direction : [ `ascending | `descending ] option S.accessor;
    is_resizing : bool S.accessor;
  }
  (** What its children are drawn of, given as a function, as HeroUI's render
      props are, each read where Solid tracks it. *)

  module Props : sig
    type t

    val check :
      ?id:string Solidtype.Check.value ->
      ?allows_sorting:bool Solidtype.Check.value ->
      ?is_row_header:bool Solidtype.Check.value ->
      ?width:column_size Solidtype.Check.value ->
      ?default_width:column_size Solidtype.Check.value ->
      ?min_width:float Solidtype.Check.value ->
      ?max_width:float Solidtype.Check.value ->
      ?pinned:[ `start | `end_ ] Solidtype.Check.value ->
      ?class_:string Solidtype.Check.value ->
      ?ref:(Dom.htmlTableCellElement -> unit) ->
      children:
        (state -> Jsx.element, [ `elements | `render ]) Solidtype.Check.children ->
      ?as_:(Solidtype.Html.Th.props -> state -> Jsx.element) ->
      ?props:t S.rest ->
      (unit -> unit) Solidtype.Html.Th.check
  end

  val make : Props.t -> Jsx.element
  val component : Props.t Jsx.component
end

(** What resizes the {!Column} it is in, HeroUI's handle on the column's edge: a
    pointer drags it, and Tab reaches it from the column's header, where its
    arrows resize the column by 10 pixels and Enter begins a resize they go on
    with, which Enter, Escape, Space, Tab or leaving it ends. Its input is named
    [aria_label], "Resizer" by default. It declares [data-hovered],
    [data-focused], [data-focus-visible], [data-resizing] and
    [data-resizable-direction]. It is used in a column of a table in a
    {!Resizable_container}. *)
module Column_resizer : sig
  type state = {
    is_hovered : bool S.accessor;
    is_focused : bool S.accessor;
    is_focus_visible : bool S.accessor;
    is_resizing : bool S.accessor;
  }
  (** What its children are drawn of, given as a function, as HeroUI's render
      props are, each read where Solid tracks it. *)

  module Props : sig
    type t

    val check :
      ?aria_label:string Solidtype.Check.value ->
      ?class_:string Solidtype.Check.value ->
      ?ref:(Dom.htmlDivElement -> unit) ->
      ?children:
        (state -> Jsx.element, [ `elements | `render ]) Solidtype.Check.children ->
      ?as_:(Solidtype.Html.Div.props -> state -> Jsx.element) ->
      ?props:t S.rest ->
      (unit -> unit) Solidtype.Html.Div.check
  end

  val make : Props.t -> Jsx.element
  val component : Props.t Jsx.component
end

(** A sortable column's label, a [<span>], and HeroUI's chevron after it while
    the column is sorted, up for ascending and turned for descending, unless
    [show_indicator] is [false]; [indicator] in its place, in a [<span>]
    HeroUI's styles turn. Its direction is its {!Column}'s, unless
    [sort_direction] says another: HeroUI's is given its column's by a render
    function. *)
module Sortable_column_header : sig
  module Props : sig
    type t

    val check :
      ?sort_direction:[ `ascending | `descending ] Solidtype.Check.value ->
      ?show_indicator:bool Solidtype.Check.value ->
      ?indicator:Jsx.element Solidtype.Check.value ->
      ?class_:string Solidtype.Check.value ->
      children:(_, [ `elements ]) Solidtype.Check.children ->
      ?as_:(Solidtype.Html.Span.props -> Jsx.element) ->
      ?props:t S.rest ->
      (unit -> unit) Solidtype.Html.Span.check
  end

  val make : Props.t -> Jsx.element
  val component : Props.t Jsx.component
end

(** The [<tbody>], its {!Row}s, or [render_empty_state] while it has none. *)
module Body : sig
  module Props : sig
    type t

    val check :
      ?render_empty_state:(unit -> Jsx.element) ->
      ?class_:string Solidtype.Check.value ->
      children:(_, [ `elements ]) Solidtype.Check.children ->
      ?as_:(Solidtype.Html.Tbody.props -> Jsx.element) ->
      ?props:t S.rest ->
      (unit -> unit) Solidtype.Html.Tbody.check
  end

  val make : Props.t -> Jsx.element
  val component : Props.t Jsx.component
end

(** A row, a [<tr role="row">] Kobalte's list focuses, named by its row header's
    cell, its [id] its key, else one of its own. In a tree, the rows written
    inside it are drawn after it while it is expanded. It declares
    [data-hovered], [data-focus-visible], [data-level], [data-expanded] and
    [data-has-child-items].

    Its action, [on_action], and its link, [href] with [target], [rel],
    [download], [href_lang], [ping] and [referrer_policy], run by Enter and as
    the selection lets a press run them, as {!Solidtype_headless.Table.Row}'s
    do. *)
module Row : sig
  module Context : sig
    val use : unit -> Solidtype_headless.Table.row
    (** The row a part is in -- its level, whether it holds rows and is
        expanded, selected or disabled -- as HeroUI's cell's render function is
        given it; outside a {!Row} it raises [Invalid_argument]. *)
  end

  module Props : sig
    type t

    val check :
      ?id:string Solidtype.Check.value ->
      ?on_action:(unit -> unit) ->
      ?href:string Solidtype.Check.value ->
      ?target:string Solidtype.Check.value ->
      ?rel:string Solidtype.Check.value ->
      ?download:string Solidtype.Check.value ->
      ?href_lang:string Solidtype.Check.value ->
      ?ping:string Solidtype.Check.value ->
      ?referrer_policy:string Solidtype.Check.value ->
      ?class_:string Solidtype.Check.value ->
      ?ref:(Dom.htmlTableRowElement -> unit) ->
      ?style:string Solidtype.Check.value ->
      children:(_, [ `elements ]) Solidtype.Check.children ->
      ?as_:(Solidtype.Html.Tr.props -> Jsx.element) ->
      ?props:t S.rest ->
      (unit -> unit) Solidtype.Html.Tr.check
  end

  val make : Props.t -> Jsx.element
  val component : Props.t Jsx.component
end

(** A cell, a [<td>], a [gridcell], or a [rowheader] in the row header's column.
    It declares [data-focus-visible], its row's [data-level], [data-expanded]
    and [data-has-child-items], and [data-tree-column] in a tree's column. *)
module Cell : sig
  module Context : sig
    val use : unit -> Solidtype_headless.Table.cell
    (** The cell a part is in, and whether it is in the tree column; outside a
        {!Cell} it raises [Invalid_argument]. *)
  end

  type state = {
    is_hovered : bool S.accessor;
    is_pressed : bool S.accessor;
    is_focused : bool S.accessor;
    is_focus_visible : bool S.accessor;
    is_selected : bool S.accessor;
    column_index : int S.accessor;
    is_tree_column : bool S.accessor;
    is_expanded : bool S.accessor;
    has_child_items : bool S.accessor;
    level : int S.accessor;
  }
  (** What its children are drawn of, given as a function, as HeroUI's render
      props are, each read where Solid tracks it. *)

  module Props : sig
    type t

    val check :
      ?class_:string Solidtype.Check.value ->
      ?ref:(Dom.htmlTableCellElement -> unit) ->
      children:
        (state -> Jsx.element, [ `elements | `render ]) Solidtype.Check.children ->
      ?as_:(Solidtype.Html.Td.props -> state -> Jsx.element) ->
      ?props:t S.rest ->
      (unit -> unit) Solidtype.Html.Td.check
  end

  val make : Props.t -> Jsx.element
  val component : Props.t Jsx.component
end

(** What loads more rows, at the end of a {!Body}, as HeroUI's [Table.LoadMore]
    does: a sentinel that calls [on_load_more] as it comes within
    [scroll_offset] heights of the view of what scrolls the table, 1 by default,
    and again as loading ends with it still in view, never while [is_loading];
    and while [is_loading], a row across every column holding its children, a
    {!Load_more_content}, which no key reaches. *)
module Load_more : sig
  module Props : sig
    type t

    val check :
      ?is_loading:bool Solidtype.Check.value ->
      ?on_load_more:(unit -> unit) ->
      ?scroll_offset:float Solidtype.Check.value ->
      ?class_:string Solidtype.Check.value ->
      ?style:string Solidtype.Check.value ->
      children:(_, [ `elements ]) Solidtype.Check.children ->
      ?as_:(Solidtype.Html.Tr.props -> Jsx.element) ->
      ?props:t S.rest ->
      (unit -> unit) Solidtype.Html.Tr.check
  end

  val make : Props.t -> Jsx.element
  val component : Props.t Jsx.component
end

(** What a loading row shows, a [<div>] centred in it: a {!Spinner}, say. *)
module Load_more_content : sig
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

(** What follows the table, inside its frame: a [<div>]. *)
module Footer : sig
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

module Props : sig
  type t

  val check :
    ?variant:[ `primary | `secondary ] Solidtype.Check.value ->
    ?class_:string Solidtype.Check.value ->
    children:(_, [ `elements ]) Solidtype.Check.children ->
    ?as_:(Solidtype.Html.Div.props -> Jsx.element) ->
    ?props:t S.rest ->
    (unit -> unit) Solidtype.Html.Div.check
end

val make : Props.t -> Jsx.element
val component : Props.t Jsx.component
