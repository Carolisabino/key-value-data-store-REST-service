-module(key_value_data_store_handler).

-export([init/2]).

init(Req0, State) ->
    Method = cowboy_req:method(Req0),
    Key = cowboy_req:binding(key, Req0),
    Req = process(Method, Key, Req0),
    {ok, Req, State}.

process(<<"GET">>, Key, Req0) ->
    case key_value_data_store:get(Key) of
        {ok, Value} ->
            reply_json(200, [{key, Key}, {value, Value}],
                      Req0);
        not_found ->
            reply_json(404, [{key, Key}, {error, <<"Key not found">>}], Req0)
    end;

process(<<"PUT">>, Key, Req0) ->
    {ok, Body, Req1} = cowboy_req:read_body(Req0),
    ok = key_value_data_store:set(Key, Body),
    reply_json(200, [{key, Key}, {value, Body}], Req1);

process(<<"DELETE">>, Key, Req0) ->
    ok = key_value_data_store:delete(Key),
    reply_json(200, [{key, Key}, {status, <<"Key-value deleted">>}], Req0);

process(_Other, _Key, Req0) ->
    cowboy_req:reply(405,
                     #{<<"content-type">> => <<"text/plain">>},
                    <<"method not allowed">>, Req0).

reply_json(Status, Props, Req) ->
    Body = jsx:encode(Props),
    cowboy_req:reply(Status,
                     #{<<"content-type">> => <<"application/json">>},
                     Body,Req).
