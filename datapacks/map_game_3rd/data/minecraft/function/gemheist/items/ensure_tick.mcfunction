## 清除玩家丢掉的木剑与队伍提醒物品
kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_weapon:1}}}}]
kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_team_item:1}}}}]
kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_carry_banner:1}}}}]

## 玩家主动丢弃宝石物品：按主动掉落处理，生成地面可拾取宝石并清除携带状态
execute as @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_gem:1}}}}] at @s run function minecraft:gemheist/items/dropped_gem

## 按 4 个 play 队伍逐玩家处理持宝显示 / 非持宝清理 / 武器补发
execute as @a[team=gemheist.red] run function minecraft:gemheist/items/ensure_one
execute as @a[team=gemheist.blue] run function minecraft:gemheist/items/ensure_one
execute as @a[team=gemheist.yellow] run function minecraft:gemheist/items/ensure_one
execute as @a[team=gemheist.green] run function minecraft:gemheist/items/ensure_one

## 队伍提醒物品：快捷栏第 8 格（hotbar.7）放置对应队伍颜色羊毛
execute as @a[tag=!gemheist.dead,gamemode=adventure,team=gemheist.red] unless items entity @s hotbar.7 minecraft:red_wool[custom_data~{gemheist_team_item:1}] run item replace entity @s hotbar.7 with minecraft:red_wool[item_name="红队",custom_data={gemheist_team_item:1},attribute_modifiers=[{id:"gemheist.teamitem",type:"attack_damage",amount:-1.0d,operation:"add_value",slot:"mainhand"}]] 1
execute as @a[tag=!gemheist.dead,gamemode=adventure,team=gemheist.blue] unless items entity @s hotbar.7 minecraft:blue_wool[custom_data~{gemheist_team_item:1}] run item replace entity @s hotbar.7 with minecraft:blue_wool[item_name="蓝队",custom_data={gemheist_team_item:1},attribute_modifiers=[{id:"gemheist.teamitem",type:"attack_damage",amount:-1.0d,operation:"add_value",slot:"mainhand"}]] 1
execute as @a[tag=!gemheist.dead,gamemode=adventure,team=gemheist.yellow] unless items entity @s hotbar.7 minecraft:yellow_wool[custom_data~{gemheist_team_item:1}] run item replace entity @s hotbar.7 with minecraft:yellow_wool[item_name="黄队",custom_data={gemheist_team_item:1},attribute_modifiers=[{id:"gemheist.teamitem",type:"attack_damage",amount:-1.0d,operation:"add_value",slot:"mainhand"}]] 1
execute as @a[tag=!gemheist.dead,gamemode=adventure,team=gemheist.green] unless items entity @s hotbar.7 minecraft:lime_wool[custom_data~{gemheist_team_item:1}] run item replace entity @s hotbar.7 with minecraft:lime_wool[item_name="绿队",custom_data={gemheist_team_item:1},attribute_modifiers=[{id:"gemheist.teamitem",type:"attack_damage",amount:-1.0d,operation:"add_value",slot:"mainhand"}]] 1
