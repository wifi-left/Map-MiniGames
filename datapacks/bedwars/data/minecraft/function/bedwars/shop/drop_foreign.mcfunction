# 商店防误放（在商店实体位置执行）
# 玩家可能趁槽位被拿空的瞬间把自己的物品塞进商店容器，而补货用的 item replace 会把它直接覆盖消失。
# 这里先把容器里的非商店物品掉到地上，再交给 resetshop 正常补货。
# 合法内容只有两类：可购买商品 bwshopitem:1、占位玻璃板 shop:1；其余都视为误放。
# 平时只做一次快速检查，只有确实存在非商店物品时才逐格处理，避免每秒扫描 27 格的开销。
execute unless items block ~ ~-1 ~ container.* *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run return 0

execute if items block ~ ~-1 ~ container.0 *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run function minecraft:bedwars/shop/drop_slot {slot:0}
execute if items block ~ ~-1 ~ container.1 *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run function minecraft:bedwars/shop/drop_slot {slot:1}
execute if items block ~ ~-1 ~ container.2 *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run function minecraft:bedwars/shop/drop_slot {slot:2}
execute if items block ~ ~-1 ~ container.3 *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run function minecraft:bedwars/shop/drop_slot {slot:3}
execute if items block ~ ~-1 ~ container.4 *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run function minecraft:bedwars/shop/drop_slot {slot:4}
execute if items block ~ ~-1 ~ container.5 *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run function minecraft:bedwars/shop/drop_slot {slot:5}
execute if items block ~ ~-1 ~ container.6 *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run function minecraft:bedwars/shop/drop_slot {slot:6}
execute if items block ~ ~-1 ~ container.7 *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run function minecraft:bedwars/shop/drop_slot {slot:7}
execute if items block ~ ~-1 ~ container.8 *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run function minecraft:bedwars/shop/drop_slot {slot:8}
execute if items block ~ ~-1 ~ container.9 *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run function minecraft:bedwars/shop/drop_slot {slot:9}
execute if items block ~ ~-1 ~ container.10 *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run function minecraft:bedwars/shop/drop_slot {slot:10}
execute if items block ~ ~-1 ~ container.11 *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run function minecraft:bedwars/shop/drop_slot {slot:11}
execute if items block ~ ~-1 ~ container.12 *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run function minecraft:bedwars/shop/drop_slot {slot:12}
execute if items block ~ ~-1 ~ container.13 *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run function minecraft:bedwars/shop/drop_slot {slot:13}
execute if items block ~ ~-1 ~ container.14 *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run function minecraft:bedwars/shop/drop_slot {slot:14}
execute if items block ~ ~-1 ~ container.15 *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run function minecraft:bedwars/shop/drop_slot {slot:15}
execute if items block ~ ~-1 ~ container.16 *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run function minecraft:bedwars/shop/drop_slot {slot:16}
execute if items block ~ ~-1 ~ container.17 *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run function minecraft:bedwars/shop/drop_slot {slot:17}
execute if items block ~ ~-1 ~ container.18 *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run function minecraft:bedwars/shop/drop_slot {slot:18}
execute if items block ~ ~-1 ~ container.19 *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run function minecraft:bedwars/shop/drop_slot {slot:19}
execute if items block ~ ~-1 ~ container.20 *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run function minecraft:bedwars/shop/drop_slot {slot:20}
execute if items block ~ ~-1 ~ container.21 *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run function minecraft:bedwars/shop/drop_slot {slot:21}
execute if items block ~ ~-1 ~ container.22 *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run function minecraft:bedwars/shop/drop_slot {slot:22}
execute if items block ~ ~-1 ~ container.23 *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run function minecraft:bedwars/shop/drop_slot {slot:23}
execute if items block ~ ~-1 ~ container.24 *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run function minecraft:bedwars/shop/drop_slot {slot:24}
execute if items block ~ ~-1 ~ container.25 *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run function minecraft:bedwars/shop/drop_slot {slot:25}
execute if items block ~ ~-1 ~ container.26 *[!custom_data~{bwshopitem:1},!custom_data~{shop:1}] run function minecraft:bedwars/shop/drop_slot {slot:26}
