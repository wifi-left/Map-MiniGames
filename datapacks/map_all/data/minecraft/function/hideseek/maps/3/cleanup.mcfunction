## 雪山：清理区域（x 258..311, y -35..28, z -618..-542）
## 旁边的小区域（x 236..258, y -33..27, z -618..-598）已不属于躲猫猫，不要加载
forceload add 258 -618 311 -542
kill @e[tag=hide.animals,type=!player]
forceload remove 258 -618 311 -542
