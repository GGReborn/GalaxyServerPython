package com.goodgamestudios.galaxy.view.tooltips
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyAdvancedExpansionTooltipProperties;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import flash.display.DisplayObject;
   
   public class GalaxyAdvancedExpansionNormalTooltip extends GalaxyAdvancedTooltip
   {
      
      public static const NAME:String = "GalaxyAdvancedExpansionNormalTooltip";
      
      public function GalaxyAdvancedExpansionNormalTooltip(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.advancedTooltip.line_bottom_1.holder.addChild(new Icon_Silicon());
         this.advancedTooltip.line_bottom_2.holder.addChild(new Icon_Titan());
      }
      
      override protected function applyProperties() : void
      {
         if(this.advancedTooltipProperties.isUseable)
         {
            textFieldManager.saveAndSetText(this.advancedTooltip.txt_info,Constants_XML_Ids.BASE_TT_EXPAND);
         }
         else
         {
            textFieldManager.saveAndSetText(this.advancedTooltip.txt_info,Constants_XML_Ids.TERMS_TT_REQUIRED_USER_LEVEL,[String(this.advancedTooltipProperties.neededLevel)]);
         }
         var _loc1_:ShopComponent = GalaxyModel.expansionData.getExpansionCostByExpansionAmount(GalaxyModel.stationData.expansionAmount);
         if(GalaxyModel.stationData.stationResource.silicon >= _loc1_.costSilicon)
         {
            this.advancedTooltip.line_bottom_1.gotoAndStop(GalaxyAdvancedExpansionTooltipProperties.RESOURCES_OK);
         }
         else
         {
            this.advancedTooltip.line_bottom_1.gotoAndStop(GalaxyAdvancedExpansionTooltipProperties.RESOURCES_MISSING);
         }
         textFieldManager.setText(this.advancedTooltip.line_bottom_1.txt_copy,String(_loc1_.costSilicon));
         if(GalaxyModel.stationData.stationResource.titan >= _loc1_.costTitan)
         {
            this.advancedTooltip.line_bottom_2.gotoAndStop(GalaxyAdvancedExpansionTooltipProperties.RESOURCES_OK);
         }
         else
         {
            this.advancedTooltip.line_bottom_2.gotoAndStop(GalaxyAdvancedExpansionTooltipProperties.RESOURCES_MISSING);
         }
         textFieldManager.setText(this.advancedTooltip.line_bottom_2.txt_copy,String(_loc1_.costTitan));
      }
      
      protected function get advancedTooltip() : ExpansionTooltipNormal
      {
         return disp as ExpansionTooltipNormal;
      }
      
      protected function get advancedTooltipProperties() : GalaxyAdvancedExpansionTooltipProperties
      {
         return properties as GalaxyAdvancedExpansionTooltipProperties;
      }
   }
}

