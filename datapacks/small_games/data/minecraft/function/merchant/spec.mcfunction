## 商贾传奇：游戏进行中加入的处理（由小游戏派对桌游模式中途加入调用）
# 全局旁观者始终旁观，不参与游戏
execute if entity @s[tag=GLOBAL.SPEC] run return run function minecraft:merchant/spec/standby
# 开局前倒计时期间加入：按正常开局玩家处理
execute if score merchant.state state matches 1 run return run function minecraft:merchant/spec/prestart
# 游戏已结束
execute if score merchant.state state matches 100.. run return run function minecraft:merchant/spec/standby
# 游戏进行中：中途加入为存活玩家
function minecraft:merchant/spec/join
