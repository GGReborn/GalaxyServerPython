package com.goodgamestudios.galaxy.view.ingameuicomponents.iso.states
{
   import com.goodgamestudios.galaxy.constants.Constants_Ammo;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.building.GalaxyBuildingInfoDialog;
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.properties.GalaxyWorldObjectDialogProperties;
   import com.goodgamestudios.galaxy.world.vo.component.AmmoComponent;
   import com.goodgamestudios.galaxy.world.vo.component.WeaponComponent;
   import flash.events.MouseEvent;
   
   public class DefenceRingMenuState extends ARingMenuState implements IRingMenuState
   {
      
      public function DefenceRingMenuState()
      {
         super();
      }
      
      override public function initComponent() : void
      {
         super.initComponent();
         this.setDefenceButton();
      }
      
      private function setDefenceButton() : void
      {
         var _loc4_:int = 0;
         var _loc5_:AmmoComponent = null;
         var _loc1_:Boolean = false;
         var _loc2_:WeaponComponent = ringMenuDelegator.targetBuilding.buildingVO.getComponent(WeaponComponent.TYPE) as WeaponComponent;
         var _loc3_:Array = _loc2_.ammos;
         for each(_loc4_ in _loc3_)
         {
            _loc5_ = GalaxyModel.ammoData.getAmmoComponentbyWodId(_loc4_);
            if(_loc5_.ammoType != Constants_Ammo.BASIC_AMMO)
            {
               _loc1_ = true;
            }
         }
         ringMenu.btn_special.visible = targetBuilding.build.isBuilded && _loc1_;
         ringMenu.btn_special.iconHolder.replaceIcon(Icon_Ammo_Simple);
         ringMenu.btn_special.textId = Constants_XML_Ids.RINGMENU_TT_BUILDING_EQUIP;
         ringMenu.btn_special.toolTipText = null;
         if(GalaxyModel.tutorialData.active)
         {
            ringMenu.btn_special.enableButton = false;
            ringMenu.btn_special.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
         }
         else
         {
            ringMenu.btn_special.enableButton = true;
         }
      }
      
      override protected function checkSpecialBuildingSettingForUpradeButton() : void
      {
         if(!GalaxyModel.researchData.isItemResearched(Constants_Basic.BUILDING_CATEGORY_DEFENSE,targetBuildingUpdateVO.wodId))
         {
            ringMenu.btn_upgradeBuilding.enableButton = false;
            ringMenu.btn_upgradeBuilding.toolTipText = Constants_XML_Ids.TERMS_TT_REQUIRED_RESEARCH_UPGRADE;
         }
      }
      
      override protected function setBoosterButton() : void
      {
         ringMenu.btn_booster.toolTipText = null;
         ringMenu.btn_booster.iconHolder.replaceIcon(Icon_BoosterBattle);
         ringMenu.btn_booster.visible = targetBuilding.build.isBuilded;
         ringMenu.btn_booster.textId = Constants_XML_Ids.PREMIUM_BONUSCATEGORY_FIGHT;
         super.setBoosterButton();
      }
      
      override protected function onClickRingMenu(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && !(param1.target as BasicButton).enabled)
         {
            return;
         }
         super.onClickRingMenu(param1);
         switch(param1.target)
         {
            case ringMenu.btn_special:
               layoutManager.showDialog(GalaxyBuildingInfoDialog.NAME,new GalaxyWorldObjectDialogProperties(targetBuilding.buildingVO));
               ringMenuDelegator.hide();
         }
      }
   }
}

