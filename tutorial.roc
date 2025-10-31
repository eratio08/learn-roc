app [main!] { pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.20.0/X73hGh05nNTkDHU06FHC0YfFaQB1pimX7gncRcao5mU.tar.br" }

import pf.Stdout

birds = 1
iguanas = 2
total = add_and_stringify({ birds, iguanas })

out_1 = "There are ${total} animals"

main! = |_args|
    Stdout.line!(out_1)

# functions and arguments
v1 = |num1, num2|
    Num.to_str(num1 + num2)

v2 = |num1, num2|
    sum = num1 + num2
    if sum == 0 then
        ""
    else
        Num.to_str(sum)

## Some doc comments
##     x = 2
v3 = |num1, num2|
    sum = num1 + num2
    if sum == 0 then
        ""
    else if sum < 0 then
        "negative"
    else
        Num.to_str(sum)

# Using records as args
v4 = |count|
    Num.to_str(count.birds + count.iguanas)

# Short hand field accessor
record_accessor = .foo

# Record destructuring with aliases
add_and_stringify = |{ birds: feathers, iguanas: lizards }|
    Num.to_str(feathers + lizards)

# Records from records
original = { birds: 5, zebras: 2, iguanas: 7, goats: 1 }
from_original = { original & birds: 4, iguanas: 3 }

# Debugging with dbg expression
pluralize = |singular, plural, count|
    dbg count

    if dbg count == 1 then
        singular
    else
        plural

# Tuples
tuples =
    # records
    dbg { test: "Some label:", value: 10 }
    # tuple
    dbg ("Some label:", 10)

    ts = ("hello", 42, ["list"])
    first = ts.0
    second = ts.1
    third = ts.2
    # destructuring
    (f, s, t) = ts
    {}

pattern_matching = |something|
    # Using tags
    stoplight_color =
        if something > 0 then
            Red
        else if something == 0 then
            Yellow
        else
            Green
    stoplight_str =
        if stoplight_color == Red then
            "red"
        else if stoplight_color == Green then
            "green"
        else
            "yellow"
    stoplight_str_2 =
        when stoplight_color is
            Red -> "red"
            Green -> "green"
            Yellow -> "yellow"

    stoplight_str_3 = |contrast|
        when stoplight_color is
            Red -> "red"
            Green | Yellow if contrast > 75 -> "not red 75"
            Green | Yellow if contrast > 50 -> "not red 50"
            Green | Yellow -> "not red"

    stoplight_color_2 =
        if something > 100 then
            Red
        else if something > 0 then
            Yellow
        else if something == 0 then
            Green
        else
            Custom ("some other color")

    # stoplight_str_4 =
    #     when stoplight_color_2 is
    #         Red -> "red"
    #         Green | Yellow -> "not red"
    #         Custom(description) -> description

    stoplight_str_2

lists =
    names = ["Sam", "Lee", "Ari"]
    _ = List.append(names, "Jess")

    _ = List.map([1, 2, 3], |num| num * 2)

    _ = List.map([1, 2, 3], Num.is_odd)

    # List.any
    # List.all

    when List.get(["a", "b", "c"], 100) is
        Ok(str) -> "Got ${str}"
        Err(OutOfBounds) -> "Not found"

results =
    _ = Result.with_default(List.get(["a", "b", "c"], 100), "d")
    _ = Result.is_ok(List.get(["a", "b", "c"], 2))
    list_get = |index|
        List.get(["a", "b", "c"], index)
    _ = Result.try(Str.to_u64("2"), list_get)

    get_letter = |index_str|
        index = Str.to_u64(index_str)?
        List.get(["a", "b"], index)

    # recovery from an Result.Err
    List.get(["a", "b"], 100) ?? ""

list_walk =
    # aka fold/reduce/flat_map
    List.walk(
        [1, 2, 3, 4, 5],
        { evens: [], odds: [] },
        |state, elem|
            if Num.is_even(elem) then
                { state & evens: List.append(state.evens, elem) }
            else
                { state & odds: List.append(state.odds, elem) },
    )

pattern_match_list = |list|
    when list is
        [] -> 0
        [Foo, ..] -> 1
        [_, ..] -> 2
        [Foo, a, ..] -> 3
        [Foo, .., Buz] -> 4
        [head, .. as tail] -> 5
        _ -> -1

pipe =
    ["a", "b", "c"]
    |> List.get(1)
    |> Result.with_default("")

# type annotations
full_name : Str, Str -> Str
full_name = |fst, lst|
    "${fst} ${lst}"

# type aliases
Musician : { first_name : Str, last_name : Str }

amy : Musician
amy = { first_name: "Amy", last_name: "Lee" }

# Type Parameters
names_2 : List Str
names_2 = ["abc"]

# Wildcard types
is_empty : List * -> Bool

# Type variables
reverse : List a -> List a

# Tag Union Types
color_from_str : Str -> [Red, Green, Yellow]

# Opaque Types
Username := Str

from_str : Str -> Username
from_str = |str|
    @Username(str)

to_str : Username -> Str
to_str = |@Username(str)|
    str

# Integers
# Frac & Int
# U8 -> 0 to 255 -> 2^8
# I8 -> -128 to 127
# I16 : -32768 to 32767
# ...etc

# Fractions
# F32 : 32 bit float
# F64 : 64 bit floats
# Dec : 128 fixed point numbers

# Record default values
table = |{ height: Str, width ?? Str, title ?? "default" }|
    "something"

# When Roc will crash
# 1. Integer operation that over flow
# 2. OOM
# 3. Collection length > OS address space
# Crashes are not recoverable, the platform decides what happens next

# Crashing Roc
crash_roc =
    crash "TODO This will crash"
# Do not use crash for error handling!

# Testing
pluralize_v2 = |singluar, plural, count|
    count_str = Num.to_str(count)
    if count == 1 then
        "${count_str} ${singluar}"
    else
        "${count_str} ${plural}"

expect pluralize_v2("cactus", "cacti", 1) == "1 cactus"
expect
    out = pluralize_v2("cactus", "cacti", 2)
    out == "2 cacti"

# expectations can be intended
# Will only run when 'roc dev' or 'roc test'
pluralize_v3 = |singluar, plural, count|
    count_str = Num.to_str(count)
    if count == 1 then
        "${count_str} ${singluar}"
    else
        expect count > 0
        "${count_str} ${plural}"

# Modules
# Each file is a module, different kind of module exist
# * app - apps combined with a platform can be compiled into an executable
# * module - provide types & function, can be imported by other modules
# * package - collection of modules to share logic across apps & platforms
# * platform - provides memory management & effects to interface with the outside world
# * hosted - all types & functions provided by the platform

# builtins != platform
# builtins do not need to be imported

# App Module Headers
# these indicates an app module
# app [main!] { pf: platform "https://..." }
# # import Stdout from the platform
# import pf.Stdout

# imports can be aliases
# import uuid.Generate as Uuid

# imports can be scoped
import pf.Stdout exposing [line!]

# Package Modules
# contain an index of modules included in the package
# package [
#     Parser,
#     String,
#     CSV,
#     HTTP,
#     Markdown,
#     Xml,
# ] {}
# generate package docs using
# roc docs /package/*.roc

# package can be remote

# importing files
# could be json / or yaml
import "test" as some_str : Str

# Effecful Functions
with_extension : Str -> Str
with_extension = |filename|
    "${filename}.roc"

import pf.File

read_file! : Str => Str
read_file! = |path|
    with_extension(path)
    |> File.read_utf8!()
    |> Result.with_default("")

import pf.Stdout
import pf.Stdin

main_2! = |_args|
    Stdout.line!("Type in somethind and press Enter:")?
    input = Stdin.line!({})?
    Stdout.line!("Your input was: ${input}")

import pf.Arg exposing [Arg]
main_3! : List Arg => Result {} [EndOfFile, StdinErr Stdin.IOErr, StdoutErr Stdout.IOErr]
main_3! = |_args|
    Stdout.line!("Type in somethind and press Enter:")?
    input = Stdin.line!({})?
    Stdout.line!("Your input was: ${input}")

main_4! : _ => Result {} [Exit I32 Str]
main_4! = |_args| Err(Exit(42, "An error happened!"))

main_5! : _ => Result {} [Exit I32 Str]
main_5! = |_args| Ok({})

# Verify the defined error is actually possible
# main! : List Arg => Result {} [Exit I32 Str]
# main! = |_args|
#     Stdout.line!("Type in something and press Enter:")?
#     input = Stdin.line!({})?
#     Stdout.line!("Your input was: ${input}")

# map errors to error codes
main_6! : List Arg => Result {} [Exit I32 Str]
main_6! = |_args|
    Result.map_err(
        my_function!({}),
        |err|
            when err is
                StdoutErr(_) -> Exit(1i32, "Error writing to stdout.")
                StdinErr(_) -> Exit(2i32, "Error writing to stdin.")
                EndOfFile -> Exit(3i32, "End of file reached."),
    )

my_function! : {} => Result {} [EndOfFile, StdinErr _, StdoutErr _]
my_function! = |{}|
    Stdout.line!("Type in something and press Enter:")?
    input = Stdin.line!({})?
    Stdout.line!("Your input was: ${input}")

# Display Roc values
inspect = |val|
    Inspect.to_str(val)

# return keyword
early_return =
    nested_fn =
        if Bool.true then
            return "test"
        else
            ""
    nested_fn

# Open Record & Closed Records
full_name_open : { first_name : Str, last_name : Str }* -> Str
full_name_open = |user|
    "${user.first_name} ${user.last_name}"

full_name_close : { first_name : Str, last_name : Str }{} -> Str
full_name_close = |user|
    "${user.first_name} ${user.last_name}"

constrained : { url : Str }a -> { url : Str }a
constrained = |record| { record & url: "https://${record.url}" }

# Type Variables in Record Annotations
