package com.goodgamestudios.galaxy.view.dialogs.building
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.GalaxyWorldObjectVOSweeper;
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
   
   public class GalaxyBuildingRepairAllDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyBuildingRepairAllDialog";
      
      private var premiumButton:PremiumButtonModel;
      
      public function GalaxyBuildingRepairAllDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.dialog.btn_premium.toolTipText = Constants_XML_Ids.REPAIR_TT_REPAIR;
         this.dialog.btn_no.toolTipText = GenericTextIds.BUTTON_CANCEL;
         this.premiumButton = new PremiumButtonModel(this.dialog.btn_premium);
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
         var _loc5_:GalaxyWorldObjectVO = null;
         var _loc6_:GalaxyWorldObjectVO = null;
         var _loc7_:GalaxyWorldObjectVO = null;
         super.applyProperties();
         var _loc1_:Boolean = this.dialogProperties.isUpgradeRequest;
         var _loc2_:Boolean = this.dialogProperties.isInteractingRequest;
         var _loc3_:Boolean = this.dialogProperties.isTechRepair;
         var _loc4_:Boolean = this.dialogProperties.isFactoryRepair;
         if(_loc1_)
         {
            _loc5_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.WODS,GalaxyModel.stationData.hqWodID) as GalaxyWorldObjectVO;
            textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.REPAIR_TITLE + _loc5_.name.toLowerCase());
            textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.REPAIR_COPY + _loc5_.name.toLowerCase());
            textFieldManager.saveAndSetText(this.dialog.txt_copy2,Constants_XML_Ids.REPAIR_COPY_REQUEST);
            GalaxyWorldObjectVOSweeper.getInstance().addObject(_loc5_);
            this.addPic(_loc5_);
            _loc5_.destroy();
         }
         else if(_loc2_ && this.dialogProperties.buildingVO != null)
         {
            textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.REPAIR_TITLE + this.dialogProperties.buildingVO.name.toLowerCase());
            textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.REPAIR_COPY + this.dialogProperties.buildingVO.name.toLowerCase());
            textFieldManager.saveAndSetText(this.dialog.txt_copy2,Constants_XML_Ids.REPAIR_COPY_REQUEST);
            this.addPic(this.dialogProperties.buildingVO);
         }
         else
         {
            textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.REPAIR_TITLE_MANAGEMENTMENU_REPAIR_ALL);
            textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.REPAIR_COPY_MANAGEMENTMENU_REPAIR_ALL_BASE,[GalaxyModel.stationData.maxBuildingRepairTime]);
            textFieldManager.saveAndSetText(this.dialog.txt_copy2,Constants_XML_Ids.REPAIR_COPY_REQUEST);
            if(this.dialogProperties.buildingVO)
            {
               this.addPic(this.dialogProperties.buildingVO);
            }
         }
         if(_loc3_)
         {
            _loc6_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.WODS,GalaxyModel.stationData.techWodId) as GalaxyWorldObjectVO;
            textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.REPAIR_TITLE + "tech");
            textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.REPAIR_COPY + "tech");
            textFieldManager.saveAndSetText(this.dialog.txt_copy2,Constants_XML_Ids.REPAIR_COPY_REQUEST);
            this.addPic(_loc6_);
            _loc6_.destroy();
         }
         if(_loc4_)
         {
            _loc7_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.WODS,GalaxyModel.stationData.factoryWodId) as GalaxyWorldObjectVO;
            textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.REPAIR_TITLE + "shipyard");
            textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.REPAIR_COPY + "shipyard");
            textFieldManager.saveAndSetText(this.dialog.txt_copy2,Constants_XML_Ids.REPAIR_COPY_REQUEST);
            this.addPic(_loc7_);
            _loc7_.destroy();
         }
      }
      
      protected function addPic(param1:GalaxyWorldObjectVO) : void
      {
         var _loc2_:StringComponent = param1.getComponent(StringComponent.TYPE) as StringComponent;
         WodPicHelper.addWodPicWithClassName(_loc2_.getPreviewClipClassName,this.dialog.assetHolder,0,0,0.8);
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
                  GalaxyModel.smartfoxClient.sendCommandVO(new C2SRepairAllVO(_loc3_));
               }
               else
               {
                  layoutManager.showDialog(GalaxyNotEnoughPremiumDialog.NAME,new GalaxyStandardYesNoDialogProperties(Constants_XML_Ids.WARNING_TITLE_NOT_ENOUGH_PREMIUM,Constants_XML_Ids.WARNING_COPY_NOT_ENOUGH_PREMIUM,controller.onClickMoreMoney,null,null,GenericTextIds.BUTTON_YES,GenericTextIds.BUTTON_CLOSE));
               }
               hide();
               break;
            case this.dialog.btn_close:
            case this.dialog.btn_no:
               hide();
         }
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

