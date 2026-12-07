##
## 定点工具：输出对齐后的方块坐标（点击可直接复制坐标数组）
##
$tellraw @a ["§8[§e定点§8] §7对齐坐标 §f[$(x), $(y), $(z)] ",{"text":"§7[点击复制]","click_event":{"action":"copy_to_clipboard","value":"[$(x), $(y), $(z)]"},"hover_event":{"action":"show_text","value":"§7复制坐标数组"}}]
