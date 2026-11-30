(** Solid's rendering on the server, [solid-js/web] as its server build exports
    it. A module of its own, since Solid's browser build lacks some of it and an
    application's browser build would name what it lacks.

    Its documents, a page for each part: [$(opam var solidtype:doc)/llms.txt].
*)

val render_to_string :
  ?nonce:string -> ?render_id:string -> (unit -> Jsx.element) -> string

val render_to_string_async :
  ?timeout_ms:int ->
  ?nonce:string ->
  ?render_id:string ->
  (unit -> Jsx.element) ->
  (string, [ `Timed_out ]) result Js.Promise.t
(** As {!render_to_string}, once every resource read has resolved:
    [Error `Timed_out] when that outlasts [timeout_ms], thirty seconds unless
    given. The promise never rejects for it. *)

type stream
(** HTML rendered as it resolves, by {!render_to_stream}. *)

type writable
(** A web [WritableStream], the standard every server runtime has. *)

val writable :
  write:(string -> unit) -> ?close:(unit -> unit) -> unit -> writable
(** [writable ~write ~close ()] gives [write] each part of the page as text, as
    it is rendered, and calls [close] once the page is whole. *)

val render_to_stream :
  ?nonce:string ->
  ?render_id:string ->
  ?on_complete_shell:((string -> unit) -> unit) ->
  ?on_complete_all:((string -> unit) -> unit) ->
  (unit -> Jsx.element) ->
  stream
(** The shell first, then each resolved part. [on_complete_shell write] and
    [on_complete_all write] may write more. *)

val pipe_to : stream -> writable -> unit Js.Promise.t
(** Writes [stream] to the writable, resolving once it is all written. *)

val pipe_to_writable :
  ?nonce:string -> (unit -> Jsx.element) -> writable -> unit
(** Renders [app] as a stream straight into the writable. *)

val generate_hydration_script :
  ?nonce:string -> ?event_names:string array -> unit -> string

type request_event
(** The request a server render answers, as the server framework gave it. *)

val get_request_event : unit -> request_event option

val use_assets : (unit -> Jsx.element) -> unit
(** Adds elements to the head of a page rendered on the server. *)

val get_assets : unit -> string
