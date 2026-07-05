-module(key_value_data_store).

-export([get/1, set/2, delete/1]).

-define(TABLE, key_value_data_store_table).

-spec get(term()) -> 
    {ok, term()} | not_found.

get(Key) ->
    case ets:lookup(?TABLE, Key) of 
        [{Key, Value}] -> {ok, Value};
        [] -> not_found
    end.

-spec set(term(), term()) ->
    ok.

set(Key, Value) ->
    true = ets:insert(?TABLE, {Key, Value}),
    ok.

-spec delete(term()) ->
    ok.

delete(Key) ->
    true = ets:delete(?TABLE, Key),
    ok.

