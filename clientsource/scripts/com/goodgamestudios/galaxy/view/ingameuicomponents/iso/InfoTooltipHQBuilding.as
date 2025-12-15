package com.goodgamestudios.galaxy.view.ingameuicomponents.iso
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.LevelComponent;
   import com.goodgamestudios.graphics.utils.ColorMatrix;
   import flash.display.MovieClip;
   
   public class InfoTooltipHQBuilding extends InfoTooltipBuilding
   {
      
      public static const NAME:String = "InfoTooltipHQBuilding";
      
      public function InfoTooltipHQBuilding(param1:MovieClip)
      {
         super(param1);
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.stationData.stationInfo.remainingShieldTimeSignal.add(this.onShieldTimeChange);
         GalaxyModel.stationData.userShield.shieldChangeSignal.add(this.onChangeShield);
         GalaxyModel.stationData.stationInfo.shieldLapsedSignal.add(this.onChangeShield);
      }
      
      override protected function showBuildingSpecifics() : void
      {
         layoutManager.ingameUIComponentManager.disableMouseInteraction();
         colorTargetAsset();
         targetBuilding.stopAllAnimations();
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.stationData.stationInfo.remainingShieldTimeSignal.remove(this.onShieldTimeChange);
         GalaxyModel.stationData.userShield.shieldChangeSignal.remove(this.onChangeShield);
         GalaxyModel.stationData.stationInfo.shieldLapsedSignal.remove(this.onChangeShield);
         super.removeEventsOnHide();
      }
      
      override protected function hideBuildingSpecifics() : void
      {
         if(targetBuilding && targetBuildingVO && !targetBuilding.isDying)
         {
            if(!targetBuilding.hasRingMenu && GalaxyModel.gfxData.animationActive)
            {
               targetBuilding.startAllAnimations();
            }
         }
         if(targetBuilding)
         {
            targetBuilding.setAssetColor(new ColorMatrix(),1);
         }
      }
      
      override protected function initComponent() : void
      {
         this.infoToolTip.txt_type.y = -116;
         this.infoToolTip.bg.height = 98;
         this.infoToolTip.bg.y = -75;
         var _loc1_:BaseDefinitionComponent = targetBuildingVO.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         textfieldManager.saveAndSetText(this.infoToolTip.txt_type,String(_loc1_.baseID) + Constants_XML_Ids.BUILDING_NAME);
         if(this.infoToolTip.txt_type.textHeight >= 34.6)
         {
            this.infoToolTip.txt_type.y -= 20;
            this.infoToolTip.bg.height = 118;
            this.infoToolTip.bg.y = -84;
         }
         var _loc2_:LevelComponent = targetBuildingVO.getComponent(LevelComponent.TYPE) as LevelComponent;
         textfieldManager.saveAndSetText(this.infoToolTip.txt_level,Constants_XML_Ids.TERMS_TT_STAGE,[_loc2_.level.toString()]);
         textfieldManager.saveAndSetText(this.infoToolTip.txt_shield,Constants_XML_Ids.TERMS_TT_SHIELD_ACTIVE,[""]);
         textfieldManager.setText(this.infoToolTip.txt_time,"");
      }
      
      private function onShieldTimeChange(param1:String) : void
      {
         textfieldManager.setText(this.infoToolTip.txt_time,param1);
      }
      
      private function onChangeShield() : void
      {
         if(!GalaxyModel.stationData.stationInfo.isShieldProtected)
         {
            hide();
         }
      }
      
      override protected function get infoToolTip() : MovieClip
      {
         return disp as InfoTooltip_HQBuilding;
      }
   }
}

