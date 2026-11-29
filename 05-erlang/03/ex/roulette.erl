-module(roulette).
-export([loop/0]).

loop() ->
	receive 
		3 -> io:format("Bang.~n"), exit({roulette,die,at,erlang:time()});
		_ -> io:format("click~n"), loop()
	end.