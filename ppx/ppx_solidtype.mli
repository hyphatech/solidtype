(** Lowers each JSX element MLX parses -- an application marked [[@JSX]] -- into
    one call of [Solidtype.Jsx], the marker the Vite plugin rewrites into
    Solid's JSX, and writes a component from [let%component].

    Its documents, a page for each part:
    [$(opam var ppx_solidtype:doc)/llms.txt].

    An element [<div class_="x" />] becomes [Jsx.el "div"], and a component
    [<Counter initial=1 />] becomes [Jsx.c Counter.component]. A value is read
    as Solid's compiler reads JSX: a literal, a JSX element, a handler ([on_]
    and its event, [on_click]), a function and a name, [<Row changed />], are
    static, and any other expression is a thunk the ppx writes, read again as
    what it reads changes, [title=(Solid.get note)]. A function given where a
    value belongs is refused by its type. A string literal, however quoted, is
    written as a JavaScript string, [{js|...|js}], its backslashes doubled, so
    text that is not ASCII and a backslash reach the page as written; one
    written [{js|...|js}] is JavaScript's already, and left as it is.

    An element's attribute is annotated with its type from the element's module
    of [Solidtype.Html], [Html.Div.class_]. Its name is given back its
    JavaScript spelling by the rule's inverse -- a keyword's trailing underscore
    dropped, a hyphen after [aria_] and [data_], [aria_label], and a capital
    after any other underscore, [read_only] -- or by the tables the generators
    write of the names the inverse does not give, [stroke_width]. One of Solid's
    namespaces wraps the value, never the name: [on_click=(Jsx.capture f)] is
    [oncapture:click], and [Jsx.native], [Jsx.prop], [Jsx.attr] and [Jsx.bool]
    name the others.

    A [data_] attribute's value is a [Jsx.data], on an element and on a
    component alike, and a string literal is written as [Jsx.data] for it. A
    component's check takes none of them, as TSX checks no hyphenated attribute
    of a component: each is passed on as a prop of its JavaScript name,
    [data_hovered] as [data-hovered].

    A component's element also applies [Counter.Props.check] to its props under
    [if false], so a prop left out or not taken is a compile error, and Melange
    writes none of it. [props=p] spreads [p] without copying it, TSX's [{...p}],
    so no prop is named [props]. A child is a string literal, an element, or a
    [Solidtype.Jsx.element], given by its name or an expression; a component's
    only child may be a function the component calls. An optional prop,
    [?title=o], is an option, read as a required prop's value is. A [Switch]
    whose only child is a [match] gets a [Match] per case, a [Match.Keyed] where
    the case binds variables, and the [match] is also checked whole, so a case
    left out is the compiler's warning.

    [let%component make ~(text : string) ?(count : int = 0) () = body] writes
    the module's [Props] -- its type, a getter per prop, [make], which builds
    props as a value, [check], and [omit], which names props by a variant of
    their own -- and [make] and [component]. In [body] a value prop is an
    accessor, read as a signal is, [Solid.get text], and a function prop is
    called, [on_pick v], an optional one giving [Some] of its result or [None]:
    each is a live read of Solid's props, so Solid tracks it. A prop may be read
    by a name of the body's own,
    [?ref:(given : (Dom.htmlDivElement -> unit) option)], so the prop [ref]
    leaves the stdlib's [ref] to the body.

    Children annotated [~(children : state Jsx.children)] are elements or a
    function of [state], checked as either; the body draws them with
    [Jsx.draw (Solid.get children) state]. A function child is typed as the
    check expects it before it is bound, so it reads a record's fields by their
    names, [s.is_pressed], though the record's module is not open.

    Given the element it draws, [let%component make ... [@@element button]], the
    component also takes [as_], a function of [Html.Button.props] that draws in
    the element's place, unless it names [as_] itself, as a part does to give
    the function its state too. A plain element it spreads [Props.others props]
    on is given that function, and a rest spread on a component carries [as_] to
    it. [<tag ?as_=o>] is that element while [o] is [None], Solid's compiled
    template as ever, and otherwise what Solid's [Dynamic] draws by the
    function, its written [ref] called beside the spread's.

    Given the element it draws, [let%component make ... [@@element button]], its
    [check] takes each of that element's attributes after its own props, typed
    as [Solidtype.Html.Button] types them, for [others] to pass on. A prop the
    element also names is the component's own, whatever the element means by it,
    and the element's attribute of that name is not taken, as TSX types a part
    [Omit<DOM, keyof Own> & Own]: a switch's [on_change] takes its state, not
    the DOM's event.

    [-internal] lowers JSX inside solidtype itself, naming its modules without
    [Solidtype.]. *)
