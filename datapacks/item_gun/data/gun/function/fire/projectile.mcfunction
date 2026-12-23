# 抛射物行为档：按 projectile_type 生成火球/箭/潜影贝子弹（默认火球）
execute if data storage gun:shot {source:"api"} run return run function gun:fire/projectile_api
execute if data entity @s {SelectedItem:{components:{"minecraft:custom_data":{gun_data:{projectile_type:"arrow"}}}}} run return run function gun:fire/arrow
function gun:fire/fireball
return 1
