## 执行者 = 仓库槽位交互实体（@s）
execute unless data entity @s interaction.player run return 0
function minecraft:gemheist/interact/parse_clicker
execute unless entity @a[tag=gemheist.clicker] run return 0

## 空手、未持宝、未在读条/冷却、距槽位 3 格内
execute if entity @a[tag=gemheist.clicker,gamemode=adventure,team=gemheist.red,tag=!gemheist.carry,tag=!gemheist.channel,tag=!gemheist.stealcd,tag=!gemheist.dead,distance=..3] run tag @a[tag=gemheist.clicker] add gemheist.steal.ok
execute if entity @a[tag=gemheist.clicker,gamemode=adventure,team=gemheist.blue,tag=!gemheist.carry,tag=!gemheist.channel,tag=!gemheist.stealcd,tag=!gemheist.dead,distance=..3] run tag @a[tag=gemheist.clicker] add gemheist.steal.ok
execute if entity @a[tag=gemheist.clicker,gamemode=adventure,team=gemheist.yellow,tag=!gemheist.carry,tag=!gemheist.channel,tag=!gemheist.stealcd,tag=!gemheist.dead,distance=..3] run tag @a[tag=gemheist.clicker] add gemheist.steal.ok
execute if entity @a[tag=gemheist.clicker,gamemode=adventure,team=gemheist.green,tag=!gemheist.carry,tag=!gemheist.channel,tag=!gemheist.stealcd,tag=!gemheist.dead,distance=..3] run tag @a[tag=gemheist.clicker] add gemheist.steal.ok

## 排除偷自己队
execute if entity @s[tag=gemheist.vault.red] run tag @a[tag=gemheist.steal.ok,team=gemheist.red] remove gemheist.steal.ok
execute if entity @s[tag=gemheist.vault.blue] run tag @a[tag=gemheist.steal.ok,team=gemheist.blue] remove gemheist.steal.ok
execute if entity @s[tag=gemheist.vault.yellow] run tag @a[tag=gemheist.steal.ok,team=gemheist.yellow] remove gemheist.steal.ok
execute if entity @s[tag=gemheist.vault.green] run tag @a[tag=gemheist.steal.ok,team=gemheist.green] remove gemheist.steal.ok

## 开始 2 秒读条
execute if entity @a[tag=gemheist.steal.ok] run tag @a[tag=gemheist.steal.ok] add gemheist.channel
execute if entity @a[tag=gemheist.steal.ok] run function minecraft:gemheist/interact/assign_code
execute if entity @a[tag=gemheist.steal.ok] run scoreboard players set @a[tag=gemheist.steal.ok] gemheist.t 0
execute if entity @a[tag=gemheist.steal.ok] run title @a[tag=gemheist.steal.ok] actionbar {"text":"§e开始偷取...","color":"yellow"}
execute if entity @a[tag=gemheist.steal.ok] at @s run playsound minecraft:block.note_block.hat player @a[tag=gemheist.steal.ok] ~ ~ ~ 0.7 1 1

tag @a[tag=gemheist.clicker] remove gemheist.clicker
tag @a[tag=gemheist.steal.ok] remove gemheist.steal.ok
