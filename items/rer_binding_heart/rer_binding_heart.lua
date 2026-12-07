function ADVR.onLoad()
    pickup.name = "Binding Heart"
    pickup.desc = "Gain 3 heart containers but your stats are locked as they are now"
    pickup.weight = 35
    pickup.maxAmount = 1
    pickup.amountUses = -1
    pickup.price = 40
    pickup.tier = 3
    pickup.spawnsIn = { relicPool.SPECIAL, relicPool.BOSS, relicPool.CHEST, relicPool.GOLDEN_CHEST, relicPool.PODEST, relicPool.SHOP, relicPool.SPECIAL, relicPool.SECRET, relicPool.SACRIFICE }
    pickup.supportedInMultiplayer = true
end

function ADVR.onPickup()
    pickup.RegisterItem()

    player.MaxHealth = player.MaxHealth + 6
    player.Health = math.min(player.Health+6, player.MaxHealth)
    player.PrimaryCritChance.LowerMaximumLimit(player.PrimaryCritChance.GetValueFloat())
    player.SecondaryCritChance.LowerMaximumLimit(player.SecondaryCritChance.GetValueFloat())
    player.PrimaryDamage.LowerMaximumLimit(player.PrimaryDamage.GetValueFloat())
    player.SecondaryDamage.LowerMaximumLimit(player.SecondaryDamage.GetValueFloat())
    player.Luck.LowerMaximumLimit(player.Luck.GetValueFloat())
    player.CritDamage.LowerMaximumLimit(player.CritDamage.GetValueFloat())
    player.EvasionChance.LowerMaximumLimit(player.EvasionChance.GetValueFloat())
    player.ShopDiscount.LowerMaximumLimit(player.ShopDiscount.GetValueFloat())
end
