<#--
 # This file is part of Fabric-Generator-MCreator.
 # Copyright (C) 2020-2026, Goldorion, opensource contributors
 #
 # Fabric-Generator-MCreator is free software: you can redistribute it and/or modify
 # it under the terms of the GNU General Public License as published by
 # the Free Software Foundation, either version 3 of the License, or
 # (at your option) any later version.
 #
 # Fabric-Generator-MCreator is distributed in the hope that it will be useful,
 # but WITHOUT ANY WARRANTY; without even the implied warranty of
 # MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 # GNU General Public License for more details.
 #
 # You should have received a copy of the GNU General Public License
 # along with Fabric-Generator-MCreator. If not, see <https://www.gnu.org/licenses/>.
-->

<#-- @formatter:off -->
package ${package}.mixin;

@Mixin(EnchantmentMenu.class)
public abstract class EnchantmentMenuMixin {

	@Unique
	private static final HashMap<Block, Integer> VALUES = new HashMap<>() {{
		put(Blocks.BOOKSHELF, 1);
		<#list w.getGElementsOfType('block')?filter(e -> e.enchantPowerBonus gt 0) as block>
		put(${JavaModName}Blocks.${block.getModElement().getRegistryNameUpper()}, ${block.enchantPowerBonus?round});
		</#list>
	}};

	@Final @Shadow private Container enchantSlots;
	@Final @Shadow private ContainerLevelAccess access;
	@Final @Shadow private RandomSource random;
	@Final @Shadow private DataSlot enchantmentSeed;

	@Unique private final EnchantmentMenu self = (EnchantmentMenu) (Object) this;

		@Inject(method = "slotsChanged(Lnet/minecraft/world/Container;)V", at = @At(value = "TAIL"))
	public void slotsChangedInject(Container container, CallbackInfo ci) {
		if (container == this.enchantSlots) {
			ItemStack itemStack = container.getItem(0);
			if (!itemStack.isEmpty() && itemStack.isEnchantable()) {
				this.access.execute((level, blockPos) -> {
					IdMap<Holder<Enchantment>> idMap = level.registryAccess().lookupOrThrow(Registries.ENCHANTMENT).asHolderIdMap();
					int i = 0;

					for (BlockPos blockPos2 : EnchantingTableBlock.BOOKSHELF_OFFSETS) {
						Block block = level.getBlockState(blockPos.offset(blockPos2)).getBlock();
						if (EnchantingTableBlock.isValidBookShelf(level, blockPos, blockPos2))
							i++;
						else if (VALUES.containsKey(block))
							i += VALUES.get(block);
					}

					this.random.setSeed((long) this.enchantmentSeed.get());

					for (int j = 0; j < 3; ++j) {
						self.costs[j] = EnchantmentHelper.getEnchantmentCost(this.random, j, i, itemStack);
						self.enchantClue[j] = -1;
						self.levelClue[j] = -1;
						if (self.costs[j] < j + 1) {
							self.costs[j] = 0;
						}
					}

					for (int j = 0; j < 3; ++j) {
						if (self.costs[j] > 0) {
							List<EnchantmentInstance> list = self.getEnchantmentList(level.registryAccess(), itemStack, j, self.costs[j]);
							if (list != null && !list.isEmpty()) {
								EnchantmentInstance enchantmentInstance = list.get(this.random.nextInt(list.size()));
								self.enchantClue[j] = idMap.getId(enchantmentInstance.enchantment());
								self.levelClue[j] = enchantmentInstance.level();
							}
						}
					}

					self.broadcastChanges();
				});
			}
		}
	}

}
<#-- @formatter:on -->