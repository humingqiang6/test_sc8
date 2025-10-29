%%====================================================================
%% OTP Application Supervisor Tree Example
%%====================================================================
%% This file demonstrates a complete OTP application structure with
%% a supervision tree containing an application, supervisor, and worker processes.
%%====================================================================

%%====================================================================
%% Application Module
%%====================================================================
-module(otp_supervisor_tree_Xk9mLp2nQa).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%%====================================================================
%% Application callbacks
%%====================================================================

start(_StartType, _StartArgs) ->
    otp_supervisor_tree_sup:start_link().

stop(_State) ->
    ok.


%%====================================================================
%% Supervisor Module
%%====================================================================
-module(otp_supervisor_tree_sup).
-behaviour(supervisor).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

-define(SERVER, ?MODULE).

%%====================================================================
%% API functions
%%====================================================================

start_link() ->
    supervisor:start_link({local, ?SERVER}, ?MODULE, []).

%%====================================================================
%% Supervisor callbacks
%%====================================================================

init([]) ->
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},

    ChildSpecs = [#{id => otp_supervisor_tree_worker,
                    start => {otp_supervisor_tree_worker, start_link, []},
                    restart => permanent,
                    shutdown => 5000,
                    type => worker,
                    modules => [otp_supervisor_tree_worker]}],
    {ok, {SupFlags, ChildSpecs}}.


%%====================================================================
%% Worker Module (Gen Server)
%%====================================================================
-module(otp_supervisor_tree_worker).
-behaviour(gen_server).

%% API
-export([start_link/0]).

%% gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2,
         terminate/2, code_change/3]).

-define(SERVER, ?MODULE).

-record(state, {}).

%%====================================================================
%% API
%%====================================================================

start_link() ->
    gen_server:start_link({local, ?SERVER}, ?MODULE, [], []).

%%====================================================================
%% gen_server callbacks
%%====================================================================

init([]) ->
    {ok, #{}}.

handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.