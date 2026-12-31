##
## 阳光守卫战：本轮结束（核心被击破或时间耗尽）→ 记录结果并播报失败原因，停留 5 秒后切换下一轮/结算
##
execute unless score sunward.state state matches 3 run return 0

# 记录本轮防守方核心剩余血量（核心生命不为负）
execute store result score #sunward.hp temp run scoreboard players get sunward.core.hp state
execute if score #sunward.hp temp matches ..-1 run scoreboard players set #sunward.hp temp 0
execute if score sunward.round board matches 1 run scoreboard players operation sunward.r1.defhp board = #sunward.hp temp
execute if score sunward.round board matches 2 run scoreboard players operation sunward.r2.defhp board = #sunward.hp temp

# 本轮核心被击破：记录破核心用时（秒）
execute if score #sunward.hp temp matches 0 run scoreboard players operation #sunward.elapsed temp = sunward.limit board
execute if score #sunward.hp temp matches 0 run scoreboard players operation #sunward.elapsed temp -= sunward.time board
execute if score #sunward.hp temp matches 0 if score sunward.round board matches 1 run scoreboard players operation sunward.r1.break board = #sunward.elapsed temp
execute if score #sunward.hp temp matches 0 if score sunward.round board matches 2 run scoreboard players operation sunward.r2.break board = #sunward.elapsed temp

# 进入失败提示等待态：冻结单位/倒计时/HUD，所有 sunward 玩家原地旁观等待 5 秒后切换
scoreboard players set sunward.state state 4
gamemode spectator @a[team=sunward]

# 失败原因标题/副标题（核心被击破 vs 时间耗尽）
execute if score #sunward.hp temp matches 0 run title @a[team=sunward] title {text:"核心被击破！",color:"red",bold:true}
execute if score #sunward.hp temp matches 0 if score sunward.round board matches 1 run title @a[team=sunward] subtitle [{text:"第 "},{score:{name:"sunward.round",objective:"board"}},{text:" 轮 · "},{text:"红队",color:"red"},{text:"防守的核心生命归零"}]
execute if score #sunward.hp temp matches 0 if score sunward.round board matches 2 run title @a[team=sunward] subtitle [{text:"第 "},{score:{name:"sunward.round",objective:"board"}},{text:" 轮 · "},{text:"蓝队",color:"blue"},{text:"防守的核心生命归零"}]
execute if score #sunward.hp temp matches 1.. run title @a[team=sunward] title {text:"时间耗尽！",color:"yellow",bold:true}
execute if score #sunward.hp temp matches 1.. if score sunward.round board matches 1 run title @a[team=sunward] subtitle [{text:"第 "},{score:{name:"sunward.round",objective:"board"}},{text:" 轮结束 · "},{text:"红队",color:"red"},{text:"防守的核心仍存活（剩余 "},{score:{name:"sunward.core.hp",objective:"state"},color:"yellow"},{text:" 血）"}]
execute if score #sunward.hp temp matches 1.. if score sunward.round board matches 2 run title @a[team=sunward] subtitle [{text:"第 "},{score:{name:"sunward.round",objective:"board"}},{text:" 轮结束 · "},{text:"蓝队",color:"blue"},{text:"防守的核心仍存活（剩余 "},{score:{name:"sunward.core.hp",objective:"state"},color:"yellow"},{text:" 血）"}]

# 失败原因聊天播报（保留原本轮结算行）
execute if score #sunward.hp temp matches 0 if score sunward.round board matches 1 run tellraw @a[team=sunward] ["§c§l核心被击破！§7红队防守的核心生命归零，蓝队进攻得手。"]
execute if score #sunward.hp temp matches 0 if score sunward.round board matches 2 run tellraw @a[team=sunward] ["§c§l核心被击破！§7蓝队防守的核心生命归零，红队进攻得手。"]
execute if score #sunward.hp temp matches 1.. if score sunward.round board matches 1 run tellraw @a[team=sunward] ["§e§l时间耗尽！§7红队防守的核心仍存活（剩余 ",{"score":{"name":"sunward.core.hp","objective":"state"},"color":"yellow"},"§7 血）。"]
execute if score #sunward.hp temp matches 1.. if score sunward.round board matches 2 run tellraw @a[team=sunward] ["§e§l时间耗尽！§7蓝队防守的核心仍存活（剩余 ",{"score":{"name":"sunward.core.hp","objective":"state"},"color":"yellow"},"§7 血）。"]

# 失败原因音效：核心被击破=信标熄灭+铁砧破坏；时间耗尽=钟声
execute if score #sunward.hp temp matches 0 as @a[team=sunward] at @s run playsound minecraft:block.beacon.deactivate player @s ~ ~ ~ 1 0.8 1
execute if score #sunward.hp temp matches 0 as @a[team=sunward] at @s run playsound minecraft:block.anvil.destroy player @s ~ ~ ~ 1 0.7 1
execute if score #sunward.hp temp matches 1.. as @a[team=sunward] at @s run playsound minecraft:block.bell.use player @s ~ ~ ~ 1 1.2 1

# 本轮结束播报
execute if score sunward.round board matches 1 run tellraw @a[team=sunward] ["§6◆ 第 1 轮结束！§7红队防守核心剩余：",{"score":{"name":"sunward.r1.defhp","objective":"board"}},"§7（蓝队累计进攻伤害：",{"score":{"name":"sunward.r1.dmg","objective":"board"}},"§7）"]
execute if score sunward.round board matches 2 run tellraw @a[team=sunward] ["§6◆ 第 2 轮结束！§7蓝队防守核心剩余：",{"score":{"name":"sunward.r2.defhp","objective":"board"}},"§7（红队累计进攻伤害：",{"score":{"name":"sunward.r2.dmg","objective":"board"}},"§7）"]

# 停留 5 秒后进入下一轮/整场结算
schedule function minecraft:sunward/round/after_end 5s replace
