# 玩家退出烽火燎原：清理职业物品、临时状态与冷却标记
clear @s *[custom_data~{blaze:"job"}]
scoreboard players reset @s blaze.job
scoreboard players reset @s blaze.pb
scoreboard players reset @s blaze.pt
tag @s remove blaze.place.ok
