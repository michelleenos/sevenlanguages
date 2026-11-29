-module(to_ten).
-export([count_to_ten/0]).

count_to_ten(N) ->
	if N == 10 ->
		io:put_chars("10"),
		io:nl();
	N < 10 ->
		io:put_chars(integer_to_list(N)),
		io:nl(),
		count_to_ten(N+1);
	true ->
		oops
	end.

count_to_ten() -> count_to_ten(1).