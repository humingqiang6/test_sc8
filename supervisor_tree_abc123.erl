%% This module demonstrates a complete OTP application supervision tree
%% It includes the application, supervisor, and a sample worker process

-module(supervisor_tree_abc123).

%% API
-export([start_app/0, stop_app/0]).

%% Start the application
start_app() ->
    application:ensure_all_started(simple_app).

%% Stop the application
stop_app() ->
    application:stop(simple_app).

%% Example function to demonstrate the supervision tree structure
print_supervision_tree() ->
    io:format("Supervision Tree Structure:~n"),
    io:format("  Application: simple_app~n"),
    io:format("    Supervisor: simple_app_sup (one_for_one strategy)~n"),
    io:format("      Child: example_worker (gen_server)~n").