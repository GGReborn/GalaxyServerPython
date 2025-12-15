package com.goodgamestudios.galaxy.view.dialogs.battle
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.station.C2SRepairAllVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.building.properties.GalaxyBuildingRepairAllDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.notenough.GalaxyNotEnoughPremiumDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardYesNoDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyRepairPortalAndAttackDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyRepairPortalAndAttackDialog";
      
      private var premiumButton:PremiumButtonModel;
      
      public function GalaxyRepairPortalAndAttackDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.dialog.btn_no.toolTipText = GenericTextIds.BUTTON_CANCEL;
         this.dialog.btn_premium.toolTipText = Constants_XML_Ids.REPAIR_TT_REPAIR;
         this.premiumButton = new PremiumButtonModel(this.dialog.btn_premium);
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.stationData.allBuildingsRepairedSignal.remove(this.onBuildingsRepaired);
         super.removeEventsOnHide();
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.dialog.btn_no.textField,GenericTextIds.BUTTON_CANCEL);
         textFieldManager.saveAndSetText(this.dialog.btn_premium.textField,Constants_XML_Ids.REPAIR_BTN_REPAIR);
         this.premiumButton.premiumCosts = this.dialogProperties.premiumCosts;
      }
      
      override protected function applyProperties() : void
      {
         super.applyProperties();
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.REPAIR_TITLE_PORTAL);
         textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.REPAIR_COPY_PORTAL);
         textFieldManager.saveAndSetText(this.dialog.txt_copy2,Constants_XML_Ids.REPAIR_COPY_REQUEST);
         this.addPortalPic();
      }
      
      private function addPortalPic() : void
      {
         var _loc1_:int = GalaxyModel.stationData.portalWodId;
         var _loc2_:GalaxyWorldObjectVO = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.WODS,_loc1_) as GalaxyWorldObjectVO;
         var _loc3_:StringComponent = _loc2_.getComponent(StringComponent.TYPE) as StringComponent;
         WodPicHelper.addWodPicWithClassName(_loc3_.getPreviewClipClassName,this.dialog.assetHolder);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.btn_premium:
               if(this.dialogProperties.premiumCosts <= GalaxyModel.userData.premium)
               {
                  _loc2_ = GalaxyModel.userData.stationList.lastViewedOwnStationId;
                  _loc3_ = new Object();
                  _loc3_.BID = _loc2_;
                  GalaxyModel.stationData.allBuildingsRepairedSignal.add(this.onBuildingsRepaired);
                  GalaxyModel.smartfoxClient.sendCommandVO(new C2SRepairAllVO(_loc3_));
                  break;
               }
               layoutManager.showDialog(GalaxyNotEnoughPremiumDialog.NAME,new GalaxyStandardYesNoDialogProperties(Constants_XML_Ids.WARNING_TITLE_NOT_ENOUGH_PREMIUM,Constants_XML_Ids.WARNING_COPY_NOT_ENOUGH_PREMIUM,controller.onClickMoreMoney,null,null,GenericTextIds.BUTTON_YES,GenericTextIds.BUTTON_CLOSE));
               hide();
               break;
            case this.dialog.btn_close:
            case this.dialog.btn_no:
               hide();
         }
      }
      
      private function onBuildingsRepaired() : void
      {
         GalaxyModel.stationData.allBuildingsRepairedSignal.remove(this.onBuildingsRepaired);
         GalaxyModel.battleData.attackEnemy();
         hide();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.premiumButton.destroy();
      }
      
      protected function get dialogProperties() : GalaxyBuildingRepairAllDialogProperties
      {
         return properties as GalaxyBuildingRepairAllDialogProperties;
      }
      
      protected function get dialog() : GalaxyBuildingRepairAll
      {
         return disp as GalaxyBuildingRepairAll;
      }
   }
}

