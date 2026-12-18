##
## 盲盒拍卖会：开箱揭晓（成交后等待约 2 秒触发）
##
scoreboard players set auction.revealed board 1
scoreboard players set auction.phase_time board 2

execute if data storage auction:round {miswrap:1} run function minecraft:auction/display/reveal_wrap with storage auction:round
execute unless data storage auction:round {miswrap:1} run function minecraft:auction/display/reveal_ok with storage auction:round
execute if data storage auction:round {miswrap:1} run function minecraft:auction/host/open_box_wrap with storage auction:round
execute unless data storage auction:round {miswrap:1} run function minecraft:auction/host/open_box_ok with storage auction:round
execute in minecraft:overworld run playsound minecraft:entity.player.levelup player @a[team=auction] -452 -59 389 1 1.2 1
function minecraft:auction/display/dynamic
function minecraft:auction/hud
