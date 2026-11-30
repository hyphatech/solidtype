(* @internationalized/date's functions: its conversions, queries and
   parsers, and the values they make and take, in Types. Generated from the
   declarations of @internationalized/date 3.12.4 by
   generate/internationalized_date.ts; never edited by hand. *)

(** Its documents, a page for each part:
    [$(opam var solidtype-internationalized-date:doc)/llms.txt]. *)

module Types = Types

external create_calendar : string -> Types.Calendar.t = "createCalendar"
[@@mel.module "@internationalized/date"]
(** Creates a `Calendar` instance from a Unicode calendar identifier string. *)

external end_of_month : Types.ZonedDateTime.t -> Types.ZonedDateTime.t
  = "endOfMonth"
[@@mel.module "@internationalized/date"]
(** Returns the last date of the month for the given date. *)

external end_of_week :
  Types.ZonedDateTime.t ->
  string ->
  ?first_day_of_week:[ `fri | `mon | `sat | `sun | `thu | `tue | `wed ] ->
  unit ->
  Types.ZonedDateTime.t = "endOfWeek"
[@@mel.module "@internationalized/date"]
(** Returns the last date of the week for the given date and locale. *)

external end_of_year : Types.ZonedDateTime.t -> Types.ZonedDateTime.t
  = "endOfYear"
[@@mel.module "@internationalized/date"]
(** Returns the last day of the year for the given date. *)

val from_absolute : float -> string -> Types.ZonedDateTime.t
(** Takes a Unix epoch (milliseconds since 1970) and converts it to the provided
    time zone.

    Raises [Invalid_argument] with \@internationalized/date's message, where it
    throws. *)

val from_absolute_opt : float -> string -> Types.ZonedDateTime.t option

val from_date : Js.Date.t -> string -> Types.ZonedDateTime.t
(** Takes a `Date` object and converts it to the provided time zone.

    Raises [Invalid_argument] with \@internationalized/date's message, where it
    throws. *)

val from_date_opt : Js.Date.t -> string -> Types.ZonedDateTime.t option

external from_date_to_local : Js.Date.t -> Types.ZonedDateTime.t
  = "fromDateToLocal"
[@@mel.module "@internationalized/date"]
(** Takes a `Date` object and converts it to the time zone identifier for the
    current user. *)

external get_day_of_week :
  [< `calendar_date | `calendar_date_time | `zoned_date_time ] Types.Value.t ->
  string ->
  ?first_day_of_week:[ `fri | `mon | `sat | `sun | `thu | `tue | `wed ] ->
  unit ->
  int = "getDayOfWeek"
[@@mel.module "@internationalized/date"]
(** Returns the day of week for the given date and locale. Days are numbered
    from zero to six, where zero is the first day of the week in the given
    locale. For example, in the United States, the first day of the week is
    Sunday, but in France it is Monday. *)

val get_hours_in_day : Types.CalendarDate.t -> string -> int
(** Returns the number of hours in the given date and time zone. Usually this is
    24, but it could be 23 or 25 if the date is on a daylight saving transition.

    Raises [Invalid_argument] with \@internationalized/date's message, where it
    throws. *)

val get_hours_in_day_opt : Types.CalendarDate.t -> string -> int option

external get_local_time_zone : unit -> string = "getLocalTimeZone"
[@@mel.module "@internationalized/date"]
(** Returns the time zone identifier for the current user. *)

external get_minimum_day_in_month :
  [< `calendar_date | `calendar_date_time | `zoned_date_time ] Types.Value.t ->
  int = "getMinimumDayInMonth"
[@@mel.module "@internationalized/date"]

external get_minimum_month_in_year :
  [< `calendar_date | `calendar_date_time | `zoned_date_time ] Types.Value.t ->
  int = "getMinimumMonthInYear"
[@@mel.module "@internationalized/date"]

external get_weeks_in_month :
  [< `calendar_date | `calendar_date_time | `zoned_date_time ] Types.Value.t ->
  string ->
  ?first_day_of_week:[ `fri | `mon | `sat | `sun | `thu | `tue | `wed ] ->
  unit ->
  int = "getWeeksInMonth"
[@@mel.module "@internationalized/date"]
(** Returns the number of weeks in the given month and locale. *)

external is_equal_calendar : Types.Calendar.t -> Types.Calendar.t -> bool
  = "isEqualCalendar"
[@@mel.module "@internationalized/date"]
(** Returns whether two calendars are the same. *)

external is_equal_day :
  [< `calendar_date | `calendar_date_time | `zoned_date_time ] Types.Value.t ->
  [< `calendar_date | `calendar_date_time | `zoned_date_time ] Types.Value.t ->
  bool = "isEqualDay"
[@@mel.module "@internationalized/date"]
(** Returns whether the given dates occur on the same day, and are of the same
    calendar system. *)

external is_equal_month :
  [< `calendar_date | `calendar_date_time | `zoned_date_time ] Types.Value.t ->
  [< `calendar_date | `calendar_date_time | `zoned_date_time ] Types.Value.t ->
  bool = "isEqualMonth"
[@@mel.module "@internationalized/date"]
(** Returns whether the given dates occur in the same month, and are of the same
    calendar system. *)

external is_equal_year :
  [< `calendar_date | `calendar_date_time | `zoned_date_time ] Types.Value.t ->
  [< `calendar_date | `calendar_date_time | `zoned_date_time ] Types.Value.t ->
  bool = "isEqualYear"
[@@mel.module "@internationalized/date"]
(** Returns whether the given dates occur in the same year, and are of the same
    calendar system. *)

external is_same_day :
  [< `calendar_date | `calendar_date_time | `zoned_date_time ] Types.Value.t ->
  [< `calendar_date | `calendar_date_time | `zoned_date_time ] Types.Value.t ->
  bool = "isSameDay"
[@@mel.module "@internationalized/date"]
(** Returns whether the given dates occur on the same day, regardless of the
    time or calendar system. *)

external is_same_month :
  [< `calendar_date | `calendar_date_time | `zoned_date_time ] Types.Value.t ->
  [< `calendar_date | `calendar_date_time | `zoned_date_time ] Types.Value.t ->
  bool = "isSameMonth"
[@@mel.module "@internationalized/date"]
(** Returns whether the given dates occur in the same month, using the calendar
    system of the first date. *)

external is_same_year :
  [< `calendar_date | `calendar_date_time | `zoned_date_time ] Types.Value.t ->
  [< `calendar_date | `calendar_date_time | `zoned_date_time ] Types.Value.t ->
  bool = "isSameYear"
[@@mel.module "@internationalized/date"]
(** Returns whether the given dates occur in the same year, using the calendar
    system of the first date. *)

val is_today :
  [< `calendar_date | `calendar_date_time | `zoned_date_time ] Types.Value.t ->
  string ->
  bool
(** Returns whether the date is today in the given time zone.

    Raises [Invalid_argument] with \@internationalized/date's message, where it
    throws. *)

val is_today_opt :
  [< `calendar_date | `calendar_date_time | `zoned_date_time ] Types.Value.t ->
  string ->
  bool option

external is_weekday :
  [< `calendar_date | `calendar_date_time | `zoned_date_time ] Types.Value.t ->
  string ->
  bool = "isWeekday"
[@@mel.module "@internationalized/date"]
(** Returns whether the given date is on a weekday in the given locale. *)

external is_weekend :
  [< `calendar_date | `calendar_date_time | `zoned_date_time ] Types.Value.t ->
  string ->
  bool = "isWeekend"
[@@mel.module "@internationalized/date"]
(** Returns whether the given date is on a weekend in the given locale. *)

external max_date :
  ?a:'a -> ?b:'b -> unit -> ('a, 'b) Types.Either.t Js.Nullable.t = "maxDate"
[@@mel.module "@internationalized/date"]
(** Returns the greater of the two provider dates. *)

external min_date : 'a -> 'b -> ('a, 'b) Types.Either.t = "minDate"
[@@mel.module "@internationalized/date"]
(** Returns the lesser of the two provider dates. *)

val now : string -> Types.ZonedDateTime.t
(** Returns the current time in the given time zone.

    Raises [Invalid_argument] with \@internationalized/date's message, where it
    throws. *)

val now_opt : string -> Types.ZonedDateTime.t option

val parse_absolute : string -> string -> Types.ZonedDateTime.t
(** Parses an ISO 8601 date and time string with a UTC offset (e.g.
    "2021-11-07T07:45:00Z" or "2021-11-07T07:45:00-07:00"). The result is
    converted to the provided time zone.

    Raises [Invalid_argument] with \@internationalized/date's message, where it
    throws. *)

val parse_absolute_opt : string -> string -> Types.ZonedDateTime.t option

val parse_absolute_to_local : string -> Types.ZonedDateTime.t
(** Parses an ISO 8601 date and time string with a UTC offset (e.g.
    "2021-11-07T07:45:00Z" or "2021-11-07T07:45:00-07:00"). The result is
    converted to the user's local time zone.

    Raises [Invalid_argument] with \@internationalized/date's message, where it
    throws. *)

val parse_absolute_to_local_opt : string -> Types.ZonedDateTime.t option

val parse_date : string -> Types.CalendarDate.t
(** Parses an ISO 8601 date string, with no time components.

    Raises [Invalid_argument] with \@internationalized/date's message, where it
    throws. *)

val parse_date_opt : string -> Types.CalendarDate.t option

val parse_date_time : string -> Types.CalendarDateTime.t
(** Parses an ISO 8601 date and time string, with no time zone.

    Raises [Invalid_argument] with \@internationalized/date's message, where it
    throws. *)

val parse_date_time_opt : string -> Types.CalendarDateTime.t option

val parse_duration : string -> Types.RequiredDateTimeDuration.t
(** Parses an ISO 8601 duration string (e.g. "P3Y6M6W4DT12H30M5S").

    Raises [Invalid_argument] with \@internationalized/date's message, where it
    throws. *)

val parse_duration_opt : string -> Types.RequiredDateTimeDuration.t option

val parse_time : string -> Types.Time.t
(** Parses an ISO 8601 time string.

    Raises [Invalid_argument] with \@internationalized/date's message, where it
    throws. *)

val parse_time_opt : string -> Types.Time.t option

val parse_zoned_date_time :
  string ->
  ?disambiguation:[ `compatible | `earlier | `later | `reject ] ->
  unit ->
  Types.ZonedDateTime.t
(** Parses an ISO 8601 date and time string with a time zone extension and
    optional UTC offset (e.g. "2021-11-07T00:45\[America/Los_Angeles\]" or
    "2021-11-07T00:45-07:00\[America/Los_Angeles\]"). Ambiguous times due to
    daylight saving time transitions are resolved according to the
    `disambiguation` parameter.

    Raises [Invalid_argument] with \@internationalized/date's message, where it
    throws. *)

val parse_zoned_date_time_opt :
  string ->
  ?disambiguation:[ `compatible | `earlier | `later | `reject ] ->
  unit ->
  Types.ZonedDateTime.t option

external reset_local_time_zone : unit -> unit = "resetLocalTimeZone"
[@@mel.module "@internationalized/date"]
(** Resets the time zone identifier for the current user. *)

val set_local_time_zone : string -> unit
(** Sets the time zone identifier for the current user.

    Raises [Invalid_argument] with \@internationalized/date's message, where it
    throws. *)

val set_local_time_zone_opt : string -> unit option

external start_of_month : Types.ZonedDateTime.t -> Types.ZonedDateTime.t
  = "startOfMonth"
[@@mel.module "@internationalized/date"]
(** Returns the first date of the month for the given date. *)

external start_of_week :
  Types.ZonedDateTime.t ->
  string ->
  ?first_day_of_week:[ `fri | `mon | `sat | `sun | `thu | `tue | `wed ] ->
  unit ->
  Types.ZonedDateTime.t = "startOfWeek"
[@@mel.module "@internationalized/date"]
(** Returns the first date of the week for the given date and locale. *)

external start_of_year : Types.ZonedDateTime.t -> Types.ZonedDateTime.t
  = "startOfYear"
[@@mel.module "@internationalized/date"]
(** Returns the first day of the year for the given date. *)

external to_calendar : 't -> Types.Calendar.t -> 't = "toCalendar"
[@@mel.module "@internationalized/date"]
(** Converts a date from one calendar system to another. *)

external to_calendar_date :
  [< `calendar_date | `calendar_date_time | `zoned_date_time ] Types.Value.t ->
  Types.CalendarDate.t = "toCalendarDate"
[@@mel.module "@internationalized/date"]
(** Converts a value with date components such as a `CalendarDateTime` or
    `ZonedDateTime` into a `CalendarDate`. *)

external to_calendar_date_time :
  [< `calendar_date | `calendar_date_time | `zoned_date_time ] Types.Value.t ->
  ?time:[< `calendar_date_time | `time | `zoned_date_time ] Types.Value.t ->
  unit ->
  Types.CalendarDateTime.t = "toCalendarDateTime"
[@@mel.module "@internationalized/date"]
(** Converts a date value to a `CalendarDateTime`. An optional `Time` value can
    be passed to set the time of the resulting value, otherwise it will default
    to midnight. *)

external to_local_time_zone : Types.ZonedDateTime.t -> Types.ZonedDateTime.t
  = "toLocalTimeZone"
[@@mel.module "@internationalized/date"]
(** Converts the given `ZonedDateTime` into the user's local time zone. *)

external to_time :
  [< `calendar_date_time | `zoned_date_time ] Types.Value.t -> Types.Time.t
  = "toTime"
[@@mel.module "@internationalized/date"]
(** Extracts the time components from a value containing a date and time. *)

val to_time_zone : Types.ZonedDateTime.t -> string -> Types.ZonedDateTime.t
(** Converts a `ZonedDateTime` from one time zone to another.

    Raises [Invalid_argument] with \@internationalized/date's message, where it
    throws. *)

val to_time_zone_opt :
  Types.ZonedDateTime.t -> string -> Types.ZonedDateTime.t option

val to_zoned :
  [< `calendar_date | `calendar_date_time | `zoned_date_time ] Types.Value.t ->
  string ->
  ?disambiguation:[ `compatible | `earlier | `later | `reject ] ->
  unit ->
  Types.ZonedDateTime.t
(** Converts a date value to a `ZonedDateTime` in the provided time zone. The
    `disambiguation` option can be set to control how values that fall on
    daylight saving time changes are interpreted.

    Raises [Invalid_argument] with \@internationalized/date's message, where it
    throws. *)

val to_zoned_opt :
  [< `calendar_date | `calendar_date_time | `zoned_date_time ] Types.Value.t ->
  string ->
  ?disambiguation:[ `compatible | `earlier | `later | `reject ] ->
  unit ->
  Types.ZonedDateTime.t option

val today : string -> Types.CalendarDate.t
(** Returns today's date in the given time zone.

    Raises [Invalid_argument] with \@internationalized/date's message, where it
    throws. *)

val today_opt : string -> Types.CalendarDate.t option
