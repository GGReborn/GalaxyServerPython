package com.goodgamestudios.galaxy.view.dialogs.management
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.controller.GalaxyWorldObjectVOSweeper;
   import com.goodgamestudios.galaxy.controller.commandVO.station.C2SRepairAllVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.outerspace.vo.IOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.management.properties.GalaxyManagementRepairAllBuildingsDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.notenough.GalaxyNotEnoughPremiumDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardYesNoDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyManagementRepairAllBuildingsDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyManagementRepairAllBuildingsDialog";
      
      private var premiumButton:PremiumButtonModel;
      
      public function GalaxyManagementRepairAllBuildingsDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.dialog.btn_premium.toolTipText = Constants_XML_Ids.REPAIR_TT_REPAIR;
         this.dialog.btn_no.toolTipText = GenericTextIds.BUTTON_CANCEL;
         super.init();
         this.premiumButton = new PremiumButtonModel(this.dialog.btn_premium);
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.dialog.btn_no.textField,GenericTextIds.BUTTON_CANCEL);
         textFieldManager.saveAndSetText(this.dialog.btn_premium.textField,Constants_XML_Ids.REPAIR_BTN_REPAIR);
         this.premiumButton.premiumCosts = SharedBalancing.BUILDING_REPAIR_ALL_PREMIUM;
      }
      
      override protected function applyProperties() : void
      {
         super.applyProperties();
         var _loc1_:IOuterSpaceObjectVO = this.dialogProperties.stationVO;
         var _loc2_:GalaxyWorldObjectVO = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.WODS,GalaxyModel.stationData.hqWodID) as GalaxyWorldObjectVO;
         GalaxyWorldObjectVOSweeper.getInstance().addObject(_loc2_);
         this.addPic(_loc2_);
         _loc2_.destroy();
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.REPAIR_TITLE_MANAGEMENTMENU_REPAIR_ALL);
         textFieldManager.saveAndSetText(this.dialog.txt_copy2,Constants_XML_Ids.REPAIR_COPY_REQUEST);
         if(GalaxyModel.userData.stationList.isMainStation(_loc1_.objectID))
         {
            textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.REPAIR_COPY_MANAGEMENTMENU_REPAIR_ALL_BASE,[_loc1_.formattedRemainingRepairTime]);
         }
         else
         {
            textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.REPAIR_COPY_MANAGEMENTMENU_REPAIR_ALL_COLONY,[_loc1_.formattedRemainingRepairTime]);
         }
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.btn_close:
            case this.dialog.btn_no:
               hide();
               break;
            case this.dialog.btn_premium:
               this.onRepair();
         }
      }
      
      private function onRepair() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Object = null;
         if(SharedBalancing.BUILDING_REPAIR_ALL_PREMIUM <= GalaxyModel.userData.premium)
         {
            _loc1_ = this.dialogProperties.stationVO.objectID;
            _loc2_ = new Object();
            _loc2_.BID = _loc1_;
            GalaxyModel.smartfoxClient.sendCommandVO(new C2SRepairAllVO(_loc2_));
         }
         else
         {
            layoutManager.showDialog(GalaxyNotEnoughPremiumDialog.NAME,new GalaxyStandardYesNoDialogProperties(Constants_XML_Ids.WARNING_TITLE_NOT_ENOUGH_PREMIUM,Constants_XML_Ids.WARNING_COPY_NOT_ENOUGH_PREMIUM,controller.onClickMoreMoney,null,null,GenericTextIds.BUTTON_YES,GenericTextIds.BUTTON_CLOSE));
         }
         hide();
      }
      
      protected function addPic(param1:GalaxyWorldObjectVO) : void
      {
         var _loc2_:StringComponent = param1.getComponent(StringComponent.TYPE) as StringComponent;
         WodPicHelper.addWodPicWithClassName(_loc2_.getPreviewClipClassName,this.dialog.assetHolder);
         param1.destroy();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.premiumButton.destroy();
      }
      
      protected function get dialogProperties() : GalaxyManagementRepairAllBuildingsDialogProperties
      {
         return properties as GalaxyManagementRepairAllBuildingsDialogProperties;
      }
      
      protected function get dialog() : GalaxyBuildingRepairAll
      {
         return disp as GalaxyBuildingRepairAll;
      }
   }
}

