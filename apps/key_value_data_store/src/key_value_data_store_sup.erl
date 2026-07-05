%%%-------------------------------------------------------------------
%% @doc key_value_data_store top level supervisor.
%% @end
%%%-------------------------------------------------------------------

-module(key_value_data_store_sup).

-behaviour(supervisor).

-export([start_link/0]).

-export([init/1]).

-define(SERVER, ?MODULE).

start_link() ->
    supervisor:start_link({local, ?SERVER}, ?MODULE, []).

%% sup_flags() = #{strategy => strategy(),         % optional
%%                 intensity => non_neg_integer(), % optional
%%                 period => pos_integer()}        % optional
%% child_spec() = #{id => child_id(),       % mandatory
%%                  start => mfargs(),      % mandatory
%%                  restart => restart(),   % optional
%%                  shutdown => shutdown(), % optional
%%                  type => worker(),       % optional
%%                  modules => modules()}   % optional
init([]) ->
    SupFlags = #{
        strategy => one_for_one,
        intensity => 5,
        period => 10
    },
    ChildSpecs = [
                  #{id => key_value_data_store_srv,
                    start => {key_value_data_store_table_srv, start_link, []},
                    restart => permanent,
                    shutdown => 5000,
                    type => worker,
                    modules => [key_value_data_store_table_srv]}],
    {ok, {SupFlags, ChildSpecs}}.

%% internal functions
