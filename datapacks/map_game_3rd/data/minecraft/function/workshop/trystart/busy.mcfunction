##
## 工坊大师：对局进行中点击开始告示牌
##
execute unless entity @s run return 0
execute if entity @s[tag=workshop.session] run return run tellraw @s ["§c工坊大师对局正在进行中，你已在本场对局中。"]
# 非本场参与者：执行加入流程（自动排队并旁观）
function workshop/join
