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

