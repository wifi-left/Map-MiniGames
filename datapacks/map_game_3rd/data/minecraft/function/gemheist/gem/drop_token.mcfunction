## 执行者 = 被击倒的携带者玩家；在脚下生成地面宝石交互+展示
execute at @s run summon minecraft:interaction ~ ~ ~ {width:1,height:1,Tags:["gemheist.gem","gemheist.gem.ground","gemheist.gem.new"],response:true}
execute at @s run summon minecraft:item_display ~ ~0.5 ~ {Tags:["gemheist.gem","gemheist.gem.ground","gemheist.gem.new"],item:{id:"minecraft:diamond",count:1},item_display:"fixed",billboard:"vertical",Glowing:1b,brightness:{sky:15,block:15}}
execute if entity @s[tag=gemheist.carry.stolen] run tag @e[tag=gemheist.gem.new] add gemheist.gem.stolen
execute if entity @s[tag=gemheist.carry.stolen] run scoreboard players operation @e[type=interaction,tag=gemheist.gem.new,limit=1] gemheist.code = @s gemheist.code
scoreboard players set @e[type=interaction,tag=gemheist.gem.new,limit=1] board 0
tag @e[tag=gemheist.gem.new] remove gemheist.gem.new
