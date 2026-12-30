<#-- @formatter:off -->

/*
 *	MCreator note: This file will be REGENERATED on each build.
 */

<#macro makeBiomeSelector biomesList>
	<#local selectorMethod = "includeByKey">
	<#local resourceKey = "ResourceKey">
	<#local filteredBiomes = w.filterBrokenReferences(biomesList)>
	<#if filteredBiomes?has_content>
		<#list filteredBiomes as restrictionBiome>
			<#if restrictionBiome?contains("#")>
				<#local selectorMethod = "tag">
				<#local resourceKey = "TagKey">
				<#break>
			</#if>
		</#list>
		BiomeSelectors.${selectorMethod}(
			<#list filteredBiomes as restrictionBiome>
				${resourceKey}.create(Registries.BIOME, Identifier.parse("${restrictionBiome?replace("#", "")}"))<#sep>,
			</#list>
		)
	<#else>
		BiomeSelectors.all()
	</#if>
</#macro>

<#assign hasStructureFeatureClass = w.getElementsOfType("feature")?filter(e -> e.getMetadata("has_nbt_structure")??)?size != 0>

package ${package}.init;

<@javacompress>
public class ${JavaModName}Features {

	public static void load() {
		
		<#list w.getElementsOfType("feature") as featureElement>
			<#assign feature = featureElement.getGeneratableElement()>
			<#if feature.hasGenerationConditions()>
				register("${featureElement.getRegistryName()}", new ${featureElement.getName()}Feature());
			</#if>
			<#if feature.hasPlacedFeature() || featureElement.getMetadata("has_nbt_structure")??>
				addToBiomes(
					"${featureElement.getRegistryName()}",
					<@makeBiomeSelector (feature.restrictionBiomes)![]/>,
					GenerationStep.Decoration.${generator.map(feature.generationStep, "generationsteps")?upper_case}
				);
			</#if>
		</#list>

		
		<#if hasStructureFeatureClass>
			register("structure_feature", new StructureFeature(StructureFeatureConfiguration.CODEC));
		</#if>

		
		<#list w.getElementsOfType("block") as blockElement>
			<#assign block = blockElement.getGeneratableElement()>
			<#if (block.generateFeature!false) || (block.hasGenerationConditions?? && block.hasGenerationConditions())>
				addToBiomes(
					"${blockElement.getRegistryName()}",
					<@makeBiomeSelector (block.restrictionBiomes)![]/>,
					GenerationStep.Decoration.UNDERGROUND_ORES
				);
			</#if>
		</#list>

		
		<#list w.getElementsOfType("plant") as plantElement>
			<#assign plant = plantElement.getGeneratableElement()>
			<#if (plant.generateFeature!false) || (plant.hasGenerationConditions?? && plant.hasGenerationConditions())>
				addToBiomes(
					"${plantElement.getRegistryName()}",
					<@makeBiomeSelector (plant.restrictionBiomes)![]/>,
					GenerationStep.Decoration.VEGETAL_DECORATION
				);
			</#if>
		</#list>
	}

	private static void addToBiomes(String registryname, Predicate<BiomeSelectionContext> biomes, GenerationStep.Decoration stage) {
	 	BiomeModifications.addFeature(biomes, stage, ResourceKey.create(Registries.PLACED_FEATURE, Identifier.fromNamespaceAndPath(${JavaModName}.MODID, registryname)));
	}

	private static void register(String registryname, Feature feature) {
		Registry.register(BuiltInRegistries.FEATURE, Identifier.fromNamespaceAndPath(${JavaModName}.MODID, registryname), feature);
	}
}
</@javacompress>
<#-- @formatter:on -->
