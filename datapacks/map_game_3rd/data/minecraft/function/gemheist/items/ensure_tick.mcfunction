## 清除玩家丢掉的木剑与队伍提醒物品
kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_weapon:1}}}}]
kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_team_item:1}}}}]
kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_carry_banner:1}}}}]

## 玩家主动丢弃宝石物品：按主动掉落处理，生成地面可拾取宝石并清除携带状态
execute as @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{gemheist_gem:1}}}}] at @s run function minecraft:gemheist/items/dropped_gem

## 持宝者：头顶图案旗帜、副手与物品栏显示“宝石”（负攻击伤害修正防止攻击）、获得缓慢
execute as @a[tag=gemheist.play,tag=gemheist.carry,gamemode=adventure] unless items entity @s armor.head minecraft:white_banner[custom_data~{gemheist_carry_banner:1}] run item replace entity @s armor.head with minecraft:white_banner[enchantments={binding_curse:1},custom_data={gemheist_carry_banner:1},banner_patterns=[{pattern:"stripe_bottom",color:"red"},{pattern:"stripe_top",color:"red"},{pattern:"circle",color:"yellow"},{pattern:"border",color:"black"}]] 1
execute as @a[tag=gemheist.play,tag=gemheist.carry,gamemode=adventure] unless items entity @s weapon.offhand minecraft:diamond[custom_data~{gemheist_gem:1}] run item replace entity @s weapon.offhand with minecraft:diamond[item_name="宝石",custom_data={gemheist_gem:1},attribute_modifiers=[{id:"gemheist.carry",type:"attack_damage",amount:-10.0d,operation:"add_value",slot:"offhand"}]] 1
execute as @a[tag=gemheist.play,tag=gemheist.carry,gamemode=adventure] unless items entity @s hotbar.8 minecraft:diamond[custom_data~{gemheist_gem:1}] run item replace entity @s hotbar.8 with minecraft:diamond[item_name="宝石",custom_data={gemheist_gem:1},attribute_modifiers=[{id:"gemheist.carry",type:"attack_damage",amount:-10.0d,operation:"add_value",slot:"offhand"}]] 1
execute as @a[tag=gemheist.play,tag=gemheist.carry,gamemode=adventure] run effect give @s minecraft:slowness 1 0 true

## 未持宝者：移除头顶旗帜、副手/物品栏宝石与缓慢
execute as @a[tag=gemheist.play,tag=!gemheist.carry,gamemode=adventure] if items entity @s armor.head minecraft:white_banner[custom_data~{gemheist_carry_banner:1}] run item replace entity @s armor.head with air
execute as @a[tag=gemheist.play,tag=!gemheist.carry,gamemode=adventure] unless items entity @s weapon.offhand air run item replace entity @s weapon.offhand with air
execute as @a[tag=gemheist.play,tag=!gemheist.carry,gamemode=adventure] if items entity @s hotbar.8 minecraft:diamond[custom_data~{gemheist_gem:1}] run item replace entity @s hotbar.8 with air
execute as @a[tag=gemheist.play,tag=!gemheist.carry,gamemode=adventure] run effect clear @s minecraft:slowness

## 武器丢失时补发到快捷栏第一格（不强制主手）
execute as @a[tag=gemheist.play,tag=!gemheist.dead,gamemode=adventure] unless items entity @s minecraft:player_inventory minecraft:wooden_sword run function minecraft:gemheist/items/give_weapon

## 队伍提醒物品：快捷栏第 8 格（hotbar.7）放置对应队伍颜色羊毛
execute as @a[tag=gemheist.play,tag=!gemheist.dead,gamemode=adventure,team=gemheist.red] unless items entity @s hotbar.7 minecraft:red_wool[custom_data~{gemheist_team_item:1}] run item replace entity @s hotbar.7 with minecraft:red_wool[item_name="红队",custom_data={gemheist_team_item:1},attribute_modifiers=[{id:"gemheist.teamitem",type:"attack_damage",amount:-1.0d,operation:"add_value",slot:"mainhand"}]] 1
execute as @a[tag=gemheist.play,tag=!gemheist.dead,gamemode=adventure,team=gemheist.blue] unless items entity @s hotbar.7 minecraft:blue_wool[custom_data~{gemheist_team_item:1}] run item replace entity @s hotbar.7 with minecraft:blue_wool[item_name="蓝队",custom_data={gemheist_team_item:1},attribute_modifiers=[{id:"gemheist.teamitem",type:"attack_damage",amount:-1.0d,operation:"add_value",slot:"mainhand"}]] 1
execute as @a[tag=gemheist.play,tag=!gemheist.dead,gamemode=adventure,team=gemheist.yellow] unless items entity @s hotbar.7 minecraft:yellow_wool[custom_data~{gemheist_team_item:1}] run item replace entity @s hotbar.7 with minecraft:yellow_wool[item_name="黄队",custom_data={gemheist_team_item:1},attribute_modifiers=[{id:"gemheist.teamitem",type:"attack_damage",amount:-1.0d,operation:"add_value",slot:"mainhand"}]] 1
execute as @a[tag=gemheist.play,tag=!gemheist.dead,gamemode=adventure,team=gemheist.green] unless items entity @s hotbar.7 minecraft:lime_wool[custom_data~{gemheist_team_item:1}] run item replace entity @s hotbar.7 with minecraft:lime_wool[item_name="绿队",custom_data={gemheist_team_item:1},attribute_modifiers=[{id:"gemheist.teamitem",type:"attack_damage",amount:-1.0d,operation:"add_value",slot:"mainhand"}]] 1
