function ADVR.onLoad()
    pickup.name = "Dandelion Bloom"
    pickup.desc = "Many coins have a small chance to spew out of pots"
    pickup.weight = 55
    pickup.maxAmount = 3
    pickup.amountUses = -1
    pickup.price = 20
    pickup.tier = 1
    pickup.entityDeathListeners = {"prop_pot"}
    pickup.spawnsIn = { relicPool.PODEST, relicPool.SHOP, relicPool.CHEST, relicPool.GOLDEN_CHEST }
    pickup.supportedInMultiplayer = true
    pickup.isSharedItem = true
end

function ADVR.onPickup()
    pickup.RegisterItem()
end

function ADVR.onPickupProxies()
   	pickup.RegisterItemNoSync()
end

function ADVR.onEntityDeath(living, source)
	if source == player.LocalPlayerRef and helperMethods.IsValidWithLuck(.05, .6, .4) then
		local pos = living.transform.position
		pickup.CallFunctionIn("Explode", 0.075, pos)
	end
end

function Explode(position)
 for i = 0, math.random(5, 10) do
        game.SpawnObjectNetwork(objects.ITEM_COIN, position)
    end
end