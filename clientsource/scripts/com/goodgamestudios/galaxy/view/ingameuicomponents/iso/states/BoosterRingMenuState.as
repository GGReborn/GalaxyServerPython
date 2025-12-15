package com.goodgamestudios.galaxy.view.ingameuicomponents.iso.states
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class BoosterRingMenuState extends ARingMenuState implements IRingMenuState
   {
      
      public function BoosterRingMenuState()
      {
         super();
      }
      
      override protected function checkSpecialBuildingSettingForUpradeButton() : void
      {
         if(!GalaxyModel.researchData.isItemResearched(Constants_Basic.BUILDING_CATEGORY_BOOSTER,targetBuildingUpdateVO.wodId))
         {
            ringMenu.btn_upgradeBuilding.enableButton = false;
            ringMenu.btn_upgradeBuilding.toolTipText = Constants_XML_Ids.TERMS_TT_REQUIRED_RESEARCH_UPGRADE;
         }
      }
   }
}

