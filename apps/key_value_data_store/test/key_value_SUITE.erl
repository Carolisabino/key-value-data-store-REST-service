-module(key_value_SUITE).
-include_lib("common_test/include/ct.hrl").
-include_lib("stdlib/include/assert.hrl").

-export([all/0, init_per_suite/1, end_per_suite/1]).

-export([
         get_missing_key_returns_404/1,
         put_then_get_returns_value/1,
         put_new_value_on_existing_key_returns_new_value/1,
         delete_then_get_returns_404/1
        ]).

-define(BASE_URL, "http://localhost:8080").

all() ->
    [
     get_missing_key_returns_404,
     put_then_get_returns_value,
     put_new_value_on_existing_key_returns_new_value,
     delete_then_get_returns_404
    ].

init_per_suite(Config) ->
    {ok, _} = application:ensure_all_started(key_value_data_store),
    {ok, _} = application:ensure_all_started(inets),
    Config.

end_per_suite(_Config) ->
    ok = application:stop(key_value_data_store),
    ok.


%% ----- Tests ----- 

get_missing_key_returns_404(_Config) ->
    {ok, {{_, 404, _}, _Headers, Body}} = 
    httpc:request(get, {?BASE_URL ++ "/key/NoExistingKey", []}, [], []),
    ?assert(string:find(Body, "Key not found") =/= nomatch).

put_then_get_returns_value(_Config) ->
    {ok, {{_, 200, _}, _, _}} = 
    httpc:request(put, {?BASE_URL ++ "/key/Key1", [], "text/plain", "value1"}, [], []),

    {ok, {{_, 200, _}, _, Body}} =
    httpc:request(get, {?BASE_URL ++ "/key/Key1", []}, [], []),
    ?assert(string:find(Body, "value1") =/= nomatch).

put_new_value_on_existing_key_returns_new_value(_Config) ->
    {ok, {{_, 200, _}, _, _}} =
    httpc:request(put, {?BASE_URL ++ "/key/key1", [], "text/plain", "value1"}, [], []),

    {ok, {{_, 200, _}, _, _}} =
    httpc:request(put, {?BASE_URL ++ "/key/key1", [], "text/plain", "newValue"}, [], []),

    {ok, {{_, 200, _}, _, Body}} = 
    httpc:request(get, {?BASE_URL ++ "/key/key1", []}, [], []),

    ?assert(string:find(Body, "newValue") =/= nomatch).

delete_then_get_returns_404(_Config) ->
    {ok, {{_, 200, _}, _, _}} =
    httpc:request(put, {?BASE_URL ++ "/key/key1", [], "text/plain", "value1"}, [], []),

    {ok, {{_, 200, _}, _, _}} =
    httpc:request(get, {?BASE_URL ++ "/key/key1", []}, [], []),

    {ok, {{_, 200, _}, _, _}} =
    httpc:request(delete, {?BASE_URL ++ "/key/key1", []}, [], []),

    {ok, {{_, 404, _}, _, Body}} = 
    httpc:request(get, {?BASE_URL ++ "/key/key1", []}, [], []),
    
    ?assert(string:find(Body, "Key not found") =/= nomatch).
