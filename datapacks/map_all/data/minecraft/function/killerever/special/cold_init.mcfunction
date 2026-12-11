##
## 雪山村庄：初始化营火定位标记（用于冻僵传送）
##
kill @e[tag=killer.cold.heater]
summon minecraft:marker -340.5 -36.5 -555.5 {Tags:["killer.cold.heater"]}
summon minecraft:marker -383.5 -36.5 -563.5 {Tags:["killer.cold.heater"]}
summon minecraft:marker -391.5 -36.5 -520.5 {Tags:["killer.cold.heater"]}
summon minecraft:marker -354.5 -35.5 -502.5 {Tags:["killer.cold.heater"]}
summon minecraft:marker -364.5 -28.5 -473.5 {Tags:["killer.cold.heater"]}
summon minecraft:marker -388.5 -28.5 -466.5 {Tags:["killer.cold.heater"]}
summon minecraft:marker -353.5 -16.5 -444.5 {Tags:["killer.cold.heater"]}
summon minecraft:marker -411.5 -35.5 -541.5 {Tags:["killer.cold.heater"]}
summon minecraft:marker -379.5 -34.5 -492.5 {Tags:["killer.cold.heater"]}
summon minecraft:marker -377.5 -35.5 -558.5 {Tags:["killer.cold.heater"]}
summon minecraft:marker -395.5 -36.5 -565.5 {Tags:["killer.cold.heater"]}
summon minecraft:marker -388.5 -36.5 -501.5 {Tags:["killer.cold.heater"]}
summon minecraft:marker -361.5 -28.5 -464.5 {Tags:["killer.cold.heater"]}
summon minecraft:marker -356.5 -28.5 -470.5 {Tags:["killer.cold.heater"]}
summon minecraft:marker -395.5 -28.5 -463.5 {Tags:["killer.cold.heater"]}
summon minecraft:marker -342.5 -15.5 -447.5 {Tags:["killer.cold.heater"]}
summon minecraft:marker -341.5 -11.5 -447.5 {Tags:["killer.cold.heater"]}
summon minecraft:marker -341.5 -4.5 -446.5 {Tags:["killer.cold.heater"]}

scoreboard players set @a[team=play.killer] killer.cold 0
scoreboard players set @a[team=play.killer] killer.cold.cd 0
tag @a remove killer.cold.near
tag @a remove killer.cold.warm
