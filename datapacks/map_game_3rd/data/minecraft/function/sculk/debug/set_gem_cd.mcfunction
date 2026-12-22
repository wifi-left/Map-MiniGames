##
## 幽匿潜行：调试设置宝石补充倒计时
## 用法：/function sculk/debug/set_gem_cd {seconds:15}
##
$scoreboard players set sculk.gem.t board $(seconds)
$tellraw @s ["§a[幽匿潜行调试] 宝石补充倒计时已设为 $(seconds) 秒。"]
