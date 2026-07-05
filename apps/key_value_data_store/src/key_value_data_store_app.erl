%%%-------------------------------------------------------------------
%% @doc key_value_data_store public API
%% @end
%%%-------------------------------------------------------------------

-module(key_value_data_store_app).

-behaviour(application).

-export([start/2, stop/1]).

start(_StartType, _StartArgs) ->
    Dispatch = cowboy_router:compile([
                                      {'_', [{"/key/:key", key_value_data_store_handler, []}
                        ]}
                                     ]),
    {ok, _} = cowboy:start_clear(
                key_value_data_store_http_listener,
                [{port, 8080}],
                #{env => #{dispatch => Dispatch}}),
    key_value_data_store_sup:start_link().

stop(_State) ->
    ok = cowboy:stop_listener(key_value_data_store_http_listener).

%% internal functions
