package com.goodgamestudios.galaxy.view.ingameuicomponents.iso.states
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   
   public class ResourceProductionRingMenuState extends ARingMenuState implements IRingMenuState
   {
      
      public function ResourceProductionRingMenuState()
      {
         super();
      }
      
      override protected function setBoosterButton() : void
      {
         ringMenu.btn_booster.toolTipText = null;
         ringMenu.btn_booster.iconHolder.replaceIcon(Icon_BoosterResources);
         ringMenu.btn_booster.visible = targetBuilding.build.isBuilded;
         ringMenu.btn_booster.textId = Constants_XML_Ids.PREMIUM_BONUSCATEGORY_PRODUCTION;
         super.setBoosterButton();
      }
   }
}

