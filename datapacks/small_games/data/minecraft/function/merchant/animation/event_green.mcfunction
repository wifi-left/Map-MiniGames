## 商贾传奇：绿色羊毛事件反馈（+100 金币）
tellraw @a[tag=play.total] [{selector:"@s"},"§a +100 金币"]
scoreboard players add @s merchant.coin 100
execute at @s run summon minecraft:text_display ~ ~1.6 ~ {Tags:["merchant.float"],text:{text:"+100 金币",color:"green",bold:true},billboard:"vertical",alignment:"center",background:1073741824,see_through:0b,shadow:1b,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute at @s run particle minecraft:happy_villager ~ ~1 ~ 0.3 0.4 0.3 0.02 12 normal
execute at @s run playsound minecraft:entity.experience_orb.pickup player @a[tag=play.total] ~ ~ ~ 1.2 1.5 1
