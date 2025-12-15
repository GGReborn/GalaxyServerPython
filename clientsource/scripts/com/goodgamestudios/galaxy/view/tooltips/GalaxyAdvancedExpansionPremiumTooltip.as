package com.goodgamestudios.galaxy.view.tooltips
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyAdvancedExpansionTooltipProperties;
   import flash.display.DisplayObject;
   
   public class GalaxyAdvancedExpansionPremiumTooltip extends GalaxyAdvancedTooltip
   {
      
      public static const NAME:String = "GalaxyAdvancedExpansionPremiumTooltip";
      
      public function GalaxyAdvancedExpansionPremiumTooltip(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.advancedTooltip.line_bottom.holder.addChild(new Icon_Premium());
      }
      
      override protected function applyProperties() : void
      {
         if(this.advancedTooltipProperties.isUseable)
         {
            textFieldManager.saveAndSetText(this.advancedTooltip.txt_tooltipmessage,Constants_XML_Ids.BASE_TT_EXPAND);
         }
         else if(GalaxyModel.tutorialData.active)
         {
            textFieldManager.saveAndSetText(this.advancedTooltip.txt_tooltipmessage,Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS);
         }
         else
         {
            textFieldManager.saveAndSetText(this.advancedTooltip.txt_tooltipmessage,Constants_XML_Ids.TERMS_TT_REQUIRED_USER_LEVEL,[String(this.advancedTooltipProperties.neededLevel)]);
         }
         this.advancedTooltip.line_bottom.gotoAndStop(GalaxyAdvancedExpansionTooltipProperties.RESOURCES_PREMIUM);
         textFieldManager.setText(this.advancedTooltip.line_bottom.txt_copy,String(Math.ceil(GalaxyModel.expansionData.getExpansionCostByExpansionAmount(GalaxyModel.stationData.expansionAmount).modifiedCostPremium)));
      }
      
      protected function get advancedTooltip() : ExpansionTooltipPremium
      {
         return disp as ExpansionTooltipPremium;
      }
      
      protected function get advancedTooltipProperties() : GalaxyAdvancedExpansionTooltipProperties
      {
         return properties as GalaxyAdvancedExpansionTooltipProperties;
      }
   }
}

