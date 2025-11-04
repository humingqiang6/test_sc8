%% Randomly named file containing OTP application supervision tree
-module('9dbe7c686b314246').

%% This module represents an OTP supervision tree
%% It includes:
%% - Application callback module
%% - Supervisor module
%% - Example worker process

-export([start_app/0, stop_app/0]).

%% Function to start the application
start_app() ->
    application:start(simple_app_app).

%% Function to stop the application
stop_app() ->
    application:stop(simple_app_app).

%% The supervision tree structure:
%%
%%                    Application
%%                         |
%%                  +------v------+
%%                  |  Supervisor |
%%                  +-------------+
%%                         |
%%                  +------v------+
%%                  | Worker(s)   |
%%                  +-------------+
%%
%% Supervision Strategy: one_for_one
%% Max Restart Intensity: 5 restarts in 10 seconds