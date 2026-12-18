##
## 节奏回响：格式化通关用时（小数部分不足两位补 0，宏：$(sec)、$(rem)）
##
$data modify storage rhythm:temp row.time_text set value "$(sec).0$(rem)"
