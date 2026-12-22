clear @s *[custom_data~{blaze:"job"}]
scoreboard players reset @s blaze.job
scoreboard players reset @s blaze.pb
scoreboard players reset @s blaze.pt
tag @s remove blaze.place.ok
tellraw @s ["§a[烽火调试] 已清理职业物品、职业记录与每回合放置计数。"]
