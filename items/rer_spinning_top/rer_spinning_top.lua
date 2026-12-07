function ADVR.onLoad()
    pickup.name = "Spinning Top"
    pickup.desc = "Gain a speed boost, but lock all stats for this floor"
    pickup.weight = 35
    pickup.maxAmount = 1
    pickup.amountUses = -1
    pickup.price = 48
    pickup.tier = 3
    pickup.spawnsIn = {relicPool.BOSS}
    pickup.supportedInMultiplayer = true
end
local stats = {

}
function ADVR.onPickup()
    pickup.RegisterItem()
    stats.luck = player.Luck.maxValue
    stats.evasion = player.EvasionChance.maxValue
    stats.primarydmg = player.PrimaryDamage.maxValue
    stats.secondarydmg = player.SecondaryDamage.maxValue
    stats.discount = player.ShopDiscount.maxValue
    stats.primarycrit = player.PrimaryCritChance.maxValue
    stats.secondarycrit = player.SecondaryCritChance.maxValue
    stats.critdmg = player.CriticalDamage.maxValue
    player.MoveSpeed.RegisterMultiplier(pickup.id, 1.25)
    player.Luck.LowerMaxValue(player.Luck.GetValueShort())
      player.EvasionChance.LowerMaxValue(player.EvasionChance.GetValueShort())
    player.PrimaryDamage.LowerMaxValue(player.PrimaryDamage.GetValueShort())
   player.SecondaryDamage.LowerMaxValue(player.SecondaryDamage.GetValueShort())
    player.ShopDiscount.LowerMaxValue(player.ShopDiscount.GetValueShort())
    player.PrimaryCritChance.LowerMaxValue(player.PrimaryCritChance.GetValueShort())
   player.SecondaryCritChance.LowerMaxValue(player.SecondaryCritChance.GetValueShort())
    player.CriticalDamage.LowerMaxValue(player.CriticalDamage.GetValueShort())
end
function ADVR.onAfterBossAreaGenerated()
    player.Luck.LowerMaxValue(stats.luck)
    player.EvasionChance.LowerMaxValue(stats.evasion)
    player.PrimaryDamage.LowerMaxValue(stats.primarydmg)
    player.SecondaryDamage.LowerMaxValue(stats.secondarydmg)
    player.ShopDiscount.LowerMaxValue(stats.discount)
    player.PrimaryCritChance.LowerMaxValue(stats.primarycrit)
    player.SecondaryCritChance.LowerMaxValue(stats.secondarycrit)
    player.CriticalDamage.LowerMaxValue(stats.critdmg)
end