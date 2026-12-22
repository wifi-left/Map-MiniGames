scoreboard players set blaze.state state 1
title @a[team=blaze.wait] title ["\u00a7c\u00a7l烽火燎原"]
title @a[team=blaze.wait] subtitle ["\u00a7e分配队伍中"]
execute as @a[team=blaze.wait] run function minecraft:blaze/tips
function minecraft:blaze/before/random_team
function minecraft:blaze/during/tag_blaze_players
execute if score blaze.special state matches 3 run function minecraft:blaze/dm/ensure_uids
title @a[tag=blaze.player] title ["\u00a7c\u00a7l烽火燎原"]
title @a[tag=blaze.player] subtitle ["\u00a7e游戏将在\u00a7c10s\u00a7e后开始"]
scoreboard players set blaze.time board 11
execute if score blaze.special state matches 1 run tellraw @a[tag=blaze.player] ["\n\u00a7b 请选择职业。职业可以在商城中切换、购买。\n"]
execute if score blaze.special state matches 2 run tellraw @a[tag=blaze.player] ["\n\u00a7b 目前特殊模式：饥饿游戏模式。在该模式下，您无法选择职业，但您可以在地图的木桶中获取装备！\n"]
execute if score blaze.special state matches 3 run tellraw @a[tag=blaze.player] ["\n\u00a7b 目前特殊模式：弹幕模式。自动弹幕朝视线发射，扩散环与贯穿矛为手动技能；请选择弹幕职业。\n"]
scoreboard players add @a[tag=blaze.player] blaze.coin 50
execute unless score blaze.special state matches 2 run function minecraft:blaze/before/sel_job