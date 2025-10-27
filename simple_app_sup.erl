-module(simple_app_sup).
-behaviour(supervisor).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

%% Helper macro for declaring children of supervisor
-define(CHILD(I, Type), {I, {I, start_link, []}, permanent, 5000, Type, [I]}).

%% ===================================================================
%% API functions
%% ===================================================================
start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%% ===================================================================
%% Supervisor callbacks
%% ===================================================================
init([]) ->
    % Define child specifications
    ChildSpecs = [
        % Example worker process
        ?CHILD(example_worker, worker)
    ],
    % Set supervisor strategy
    RestartStrategy = one_for_one,
    MaxRestarts = 1000,
    MaxTime = 3600,
    
    SupFlags = {RestartStrategy, MaxRestarts, MaxTime},
    
    {ok, {SupFlags, ChildSpecs}}.