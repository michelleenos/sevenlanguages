-module(keyvals).
-export([getvalue/2]).

getvalue(Key, List) ->
	Found = lists:keyfind(Key, 1, List),
	if 
		Found == false -> false;
		true -> element(2, Found)
	end.


% Languages = [{erlang, "a functional language"}, {ruby, "an oo language"}].
% keyvals:getvalue(erlang, Languages).