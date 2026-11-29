-module(shopping).
-export([totals/1]).

% { item, quantity, price }
% ShoppingList = [{apples, 3, 0.50}, {bananas, 4, 1}].

totals(ShoppingList) ->
	[{Item, Quantity * Price} || {Item, Quantity, Price} <- ShoppingList].