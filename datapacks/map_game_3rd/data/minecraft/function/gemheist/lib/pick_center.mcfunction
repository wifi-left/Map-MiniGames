## 宏：按索引把中央刷新点载入 gemheist:temp current_center
data modify storage gemheist:temp current_center set value {}
$data modify storage gemheist:temp current_center set from storage gemheist:config center_points[$(idx)]
