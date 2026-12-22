playsound ui.button.click player @s ~ ~ ~ 1 1 1
execute unless score blaze.state state matches 2..10 run tellraw @s ["\u00a7c这个时间你无法打开商店！"]
execute unless score blaze.state state matches 2..10 run return 0
execute if score blaze.special state matches 3 if score blaze.mode board matches 2 run dialog show @s blaze/dm_shop_brawl
execute if score blaze.special state matches 3 unless score blaze.mode board matches 2 run dialog show @s blaze/dm_shop
execute unless score blaze.special state matches 3 if score blaze.mode board matches 2 run dialog show @s blaze/shop_brawl
execute unless score blaze.special state matches 3 unless score blaze.mode board matches 2 run dialog show @s blaze/shop
