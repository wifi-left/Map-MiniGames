##
## 蓝图筑造：对局进行中点击开始告示牌
##
execute unless entity @s run return 0
execute if entity @s[tag=blueprint.session] run return run tellraw @s ["§c蓝图筑造对局正在进行中，你已在本场对局中。"]
# 非本场参与者：执行加入流程（自动排队并旁观）
function blueprint/join
