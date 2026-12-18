##
## 盲盒拍卖会：使用放弃牌，放弃本轮竞价机会
##
advancement revoke @s only minecraft:auction/use_pass
execute unless score auction.state state matches 3 run return 0
execute unless entity @s[tag=auction.in] run return 0
execute if entity @s[tag=auction.high] run return 0

function minecraft:auction/item/consume
tag @s remove auction.in
tellraw @a[team=auction] [{"selector":"@s","color":"yellow"}," §c放弃了本轮竞价机会。"]
execute in minecraft:overworld run playsound minecraft:entity.villager.no player @a[team=auction] -452 -59 389 1 0.9 1
function minecraft:auction/display/dynamic
function minecraft:auction/hud
function minecraft:auction/flow/check
