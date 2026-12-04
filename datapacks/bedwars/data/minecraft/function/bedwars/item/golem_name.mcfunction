# 铁傀儡头顶名称：每秒刷新剩余血量与剩余寿命
# 由 golem_second 通过 function ... with entity @s data.bw.golem 调用
$data modify entity @s CustomName set value '{"text":"铁傀儡守卫 §7生命 §c$(hp)/$(hp_max) §7· §e剩余 $(s)s"}'
