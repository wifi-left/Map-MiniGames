# 仅当前行动玩家且手持骰子道具时响应（兼容粉色事件“再次操作”）
execute unless entity @s[tag=merchant.turn.now] run return 0
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{action:touzi}}}}] run function minecraft:merchant/player/action/sel_touzi
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{action:big_touzi}}}}] run function minecraft:merchant/player/action/sel_big_touzi
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{action:small_touzi}}}}] run function minecraft:merchant/player/action/sel_small_touzi
