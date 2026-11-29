-module(words).
-export([countwords/1]).

% countwords(Input) -> string:words(Input).

countwords(Input, N) -> 
	Substr = string:find(string:trim(Input), " "),
	if Substr == nomatch ->
		N + 1;
	true ->
		countwords(Substr, N + 1)
	end.
countwords(Input) -> countwords(Input, 0).

		
