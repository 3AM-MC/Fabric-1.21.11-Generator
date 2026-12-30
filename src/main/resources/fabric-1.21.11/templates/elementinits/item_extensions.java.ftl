<#-- @formatter:off -->
<#include "../mcitems.ftl">
<#include "../procedures.java.ftl">

/*
 *	MCreator note: This file will be REGENERATED on each build.
 */

package ${package}.init;

<@javacompress>
public class ${JavaModName}ItemExtensions {

	public static void load() {
        <#list itemextensions?filter(e -> e.compostLayerChance gt 0) as extension>
        CompostingChanceRegistry.INSTANCE.add(${mappedMCItemToItem(extension.item)}, ${extension.compostLayerChance}f);
		</#list>

        <#if w.getGElementsOfType('itemextension')?filter(e -> e.enableFuel)?size != 0>
		FuelRegistryEvents.BUILD.register((builder, context) -> {
            <#list itemextensions?filter(e -> e.enableFuel) as extension>
                <#if hasProcedure(extension.fuelSuccessCondition)>if(<@procedureOBJToConditionCode extension.fuelSuccessCondition/>)</#if>
                    builder.add(${mappedMCItemToItem(extension.item)},
                    <#if hasProcedure(extension.fuelPower)>
                        (int) <@procedureOBJToNumberCode extension.fuelPower/>
                    <#else>
                        ${extension.fuelPower.getFixedValue()}
                    </#if>);
            </#list>
		});
		</#if>
	}
}</@javacompress>
<#-- @formatter:on -->