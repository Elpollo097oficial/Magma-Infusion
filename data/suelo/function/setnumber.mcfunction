$execute as @e[type=minecraft:item,nbt={OnGround:1b},tag=!Magma_tru] at @s if block ~ ~-1 ~ minecraft:magma_block run scoreboard players add @s magma $(m)
execute as @e[type=minecraft:item,nbt={OnGround:1b},tag=!Magma_tru] at @s if block ~ ~-1 ~ minecraft:magma_block run tag @s add Magma_tru

$execute as @e[type=minecraft:item,nbt={OnGround:1b}] if score @s magma matches 100.. run data merge entity @s {CustomNameVisible:1b,CustomName:{"bold":true,"color":"green","text":"$(x)s"}}
$execute as @e[type=minecraft:item,nbt={OnGround:1b}] if score @s magma matches ..99 run data merge entity @s {CustomNameVisible:1b,CustomName:{"bold":true,"color":"red","text":"$(x)s"}}

#particles
execute as @e[type=minecraft:item,scores={magma=100..}] at @s run particle minecraft:cloud ~ ~ ~ 0 0 0 0.1 1 force @a
execute as @e[type=minecraft:item,scores={magma=..100}] at @s run particle minecraft:flame ~ ~ ~ 0 0 0 0.1 1 force @a
execute as @e[type=minecraft:item,tag=magma_true] at @s run particle minecraft:explosion ~ ~ ~ 0 0 0 0.1 1 force @a

#agregar al contador de items eliminados
execute as @e[type=minecraft:item,tag=magma_true] at @s run scoreboard players add magma magma_comer 1
execute as @e[type=minecraft:item,tag=magma_true] at @s run playsound minecraft:block.fire.extinguish ambient @a ~ ~ ~ 1 0.1
execute as @e[type=minecraft:item,scores={magma=..0}] at @s run tag @s add magma_true
#dar el logro al jugador mas cercamo
execute as @e[type=minecraft:item,scores={magma=..0}] at @s run advancement grant @p[distance=..10] until suelo:magma/item
#eliminar el item
execute as @e[type=minecraft:item,tag=magma_true] at @s run kill @s


#Notas
# El numero que aparece arriba de los items se comparte los items siempre tendran los mismos numeros 
# ejemplo si yo tiro un item y este llega a los 10s y luego tiro otro el item que tenia 10s se le modifica el tiempo a 200s no quiere decir que el item no se elimine solo es un error visual