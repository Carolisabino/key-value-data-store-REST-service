-module(key_value_tests).

-include_lib("eunit/include/eunit.hrl").

key_value_store_test_() ->
    {setup, 
    fun setup/0,
    fun cleanup/1,
     [
      fun get_missing_key_returns_not_found/0,
      fun set_then_get_returns_value/0,
      fun overwrite_existing_value/0,
      fun delete_then_get_returns_not_found/0
     ]}.

setup() ->
    {ok, Pid} = key_value_data_store_table_srv:start_link(),
    Pid.

cleanup(Pid) ->
    ok = gen_server:stop(Pid).

get_missing_key_returns_not_found() ->
    ?assertEqual(not_found,  key_value_data_store:get(<<"Invalid key">>)).

set_then_get_returns_value() ->
    ok = key_value_data_store:set(<<"key1">>, <<"value1">>),
    ?assertEqual({ok, <<"value1">>}, key_value_data_store:get(<<"key1">>)).

overwrite_existing_value() ->
    ok = key_value_data_store:set(<<"key1">>, <<"value1">>),
    ok = key_value_data_store:set(<<"key1">>, <<"value2">>),
    ?assertEqual({ok, <<"value2">>}, key_value_data_store:get(<<"key1">>)).

delete_then_get_returns_not_found() ->
    ok = key_value_data_store:set(<<"key1">>, <<"value1">>),
    ok = key_value_data_store:delete(<<"key1">>),
    ?assertEqual(not_found, key_value_data_store:get(<<"key1">>)).
