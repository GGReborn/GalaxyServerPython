package com.goodgamestudios.galaxy.view.panels.unit
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.controller.commandVO.unit.C2SCancelUnitConstructionVO;
   import com.goodgamestudios.galaxy.controller.commandVO.unit.C2SFastCompleteUnitVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.model.components.unit.UnitConstructionSlotVO;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.GalaxyToolTipManager;
   import com.goodgamestudios.galaxy.view.components.buildlist.BasicBuildListItem;
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.GalaxyWorldObjectCancelProgressDialog;
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.properties.GalaxyWorldObjectCancelDialogProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.LevelComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyUnitShopConstructionListItem extends BasicBuildListItem
   {
      
      private var premiumButton:PremiumButtonModel;
      
      public function GalaxyUnitShopConstructionListItem(param1:MovieClip)
      {
         super(param1);
         ITEM_SIZE = 140;
         ITEM_SPACE = 7;
         ITEM_SLOTSIZE = ITEM_SIZE + ITEM_SPACE;
         this.unitPackageListItemMC.content.mouseChildren = false;
         this.unitPackageListItemMC.content.mouseEnabled = false;
         this.unitPackageListItemMC.slotInfo.mouseEnabled = false;
         this.unitPackageListItemMC.slotInfo.mouseChildren = false;
         this.unitPackageListItemMC.icon_Lock.mouseEnabled = false;
         this.unitPackageListItemMC.icon_Lock.mouseChildren = false;
         if(GalaxyModel.tutorialData.active)
         {
            this.unitPackageListItemMC.btn_cancel.toolTipText = GenericTextIds.BUTTON_CANCEL;
            this.unitPackageListItemMC.btn_cancel.enableButton = false;
         }
         else
         {
            this.unitPackageListItemMC.btn_cancel.addEventListener(MouseEvent.CLICK,this.onClickCancel);
         }
         this.unitPackageListItemMC.btn_instant.addEventListener(MouseEvent.CLICK,this.onClickInstant);
         this.unitPackageListItemMC.controlLamp.gotoAndStop(1);
         this.premiumButton = new PremiumButtonModel(this.unitPackageListItemMC.btn_instant);
      }
      
      override public function setIcons() : void
      {
         this.unitPackageListItemMC.btn_cancel.toolTipText = Constants_XML_Ids.UNITMENU_TT_CONSTRUCTION_CANCEL;
         this.unitPackageListItemMC.toolTipText = null;
         this.unitPackageListItemMC.id.gotoAndStop(this.unitPackageSlotVO.pos + 1);
         this.unitPackageListItemMC.icon_Lock.mouseEnabled = this.unitPackageListItemMC.icon_Lock.mouseChildren = false;
         this.unitPackageListItemMC.content.progressMask.scaleX = 0;
         textfieldManager.saveAndSetText(this.unitPackageListItemMC.slotInfo.txt_inactive,"");
         if(isLocked)
         {
            this.applyLockedStatus();
         }
         if(isFree)
         {
            this.applyFreeStatus();
         }
         if(UnitConstructionSlotVO(slotVO).isPaused)
         {
            this.applyWaitingStatus();
         }
         else if(!isFree && !isLocked)
         {
            this.applyProgressStatus();
         }
      }
      
      private function applyWaitingStatus() : void
      {
         this.unitPackageListItemMC.controlLamp.gotoAndStop(1);
         this.unitPackageListItemMC.icon_Lock.visible = false;
         this.unitPackageListItemMC.content.visible = true;
         this.unitPackageListItemMC.btn_cancel.visible = false;
         this.unitPackageListItemMC.btn_instant.visible = false;
         this.unitPackageListItemMC.slotInfo.visible = false;
         this.unitPackageListItemMC.toolTipText = Constants_XML_Ids.UNITMENU_TT_SLOT_ACTIVE_STACK + GalaxyToolTipManager.ID_PARAM_SEPERATOR + [String(this.unitPackageSlotVO.amount)].toString();
         textfieldManager.saveAndSetText(this.unitPackageListItemMC.content.txt_inactive,Constants_XML_Ids.UNITMENU_COPY_SLOT_STACK_WAITING);
         this.setItemText();
      }
      
      private function applyProgressStatus() : void
      {
         this.unitPackageListItemMC.controlLamp.gotoAndStop(2);
         this.unitPackageListItemMC.icon_Lock.visible = false;
         this.unitPackageListItemMC.content.visible = true;
         this.unitPackageListItemMC.btn_cancel.visible = true;
         this.unitPackageListItemMC.slotInfo.visible = false;
         this.unitPackageListItemMC.btn_instant.visible = true;
         this.unitPackageListItemMC.btn_instant.enableButton = true;
         this.unitPackageListItemMC.toolTipText = Constants_XML_Ids.UNITMENU_TT_SLOT_ACTIVE_CONSTRUCTION + GalaxyToolTipManager.ID_PARAM_SEPERATOR + [String(this.unitPackageSlotVO.amount)].toString();
         if(GalaxyModel.tutorialData.active)
         {
            GalaxyLayoutManager.getInstance().tutorialLayoutElementsManager.spotOnElement(this.unitPackageListItemMC);
         }
      }
      
      private function applyLockedStatus() : void
      {
         this.unitPackageListItemMC.content.visible = false;
         this.unitPackageListItemMC.slotInfo.visible = false;
         this.unitPackageListItemMC.toolTipText = Constants_XML_Ids.UNITMENU_TT_SLOT_CLOSED;
         this.unitPackageListItemMC.icon_Lock.visible = true;
         this.unitPackageListItemMC.btn_cancel.visible = false;
         this.unitPackageListItemMC.btn_instant.visible = false;
      }
      
      private function applyFreeStatus() : void
      {
         this.unitPackageListItemMC.icon_Lock.visible = false;
         this.unitPackageListItemMC.content.visible = false;
         this.unitPackageListItemMC.slotInfo.visible = true;
         this.unitPackageListItemMC.btn_cancel.visible = false;
         this.unitPackageListItemMC.btn_instant.visible = false;
         textfieldManager.setText(this.unitPackageListItemMC.slotInfo.txt_amount_total,GalaxyModel.stationData.stationResource.concurrentUnitProduction.toString());
         textfieldManager.saveAndSetText(this.unitPackageListItemMC.slotInfo.txt_inactive,Constants_XML_Ids.UNITMENU_COPY_SLOT_INACTIVE);
         this.unitPackageListItemMC.toolTipText = Constants_XML_Ids.UNITMENU_TT_SLOT_INACTIVE;
      }
      
      override public function initItem() : void
      {
         this.unitPackageSlotVO.unitPackageSlotUpdateSignal.add(this.refreshData);
      }
      
      private function onClickInstant(param1:MouseEvent) : void
      {
         if(this.unitPackageListItemMC.btn_instant.enabled == false)
         {
            return;
         }
         this.unitPackageListItemMC.btn_instant.enableButton = false;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SFastCompleteUnitVO());
      }
      
      private function onClickCancel(param1:MouseEvent) : void
      {
         var _loc3_:GalaxyWorldObjectCancelDialogProperties = null;
         var _loc2_:GalaxyWorldObjectVO = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.UNITS,this.unitPackageSlotVO.wodId) as GalaxyWorldObjectVO;
         var _loc4_:ShopComponent = _loc2_.getComponent(ShopComponent.TYPE) as ShopComponent;
         var _loc5_:Boolean = _loc4_.isPremiumOnly;
         var _loc6_:String = Constants_XML_Ids.WARNING_TITLE_UNIT_CONSTRUCTION_CANCEL;
         var _loc7_:String = _loc5_ ? Constants_XML_Ids.WARNING_COPY_UNIT_CONSTRUCTION_CANCEL_PREMIUM : Constants_XML_Ids.WARNING_COPY_UNIT_CONSTRUCTION_CANCEL_PREMIUM;
         var _loc8_:String = Constants_XML_Ids.WARNING_BTN_UNIT_CONSTRUCTION_CANCEL;
         var _loc9_:String = Constants_XML_Ids.WARNING_TT_UNIT_CONSTRUCTION_CANCEL;
         _loc3_ = new GalaxyWorldObjectCancelDialogProperties(this.unitPackageSlotVO.amount,_loc2_,_loc6_,_loc7_,_loc8_,_loc9_,this.onCancelConstruction);
         GalaxyLayoutManager.getInstance().showDialog(GalaxyWorldObjectCancelProgressDialog.NAME,_loc3_);
         _loc2_.destroy();
      }
      
      private function onCancelConstruction(param1:Object = null) : void
      {
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SCancelUnitConstructionVO());
      }
      
      public function refreshData() : void
      {
         this.setItemText();
         textfieldManager.setText(this.unitPackageListItemMC.content.txt_inactive,TimeStringHelper.getShortTimeStringBySeconds(this.unitPackageSlotVO.progressTimeLeftInSeconds,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT));
         this.unitPackageListItemMC.controlLamp.gotoAndStop(2);
         this.unitPackageListItemMC.content.progressMask.scaleX = this.unitPackageSlotVO.progressInPercent;
         var _loc1_:Number = SharedBalancing.calcPremiumForTimeInSeconds(this.unitPackageSlotVO.progressTimeLeftInSeconds,GalaxyModel.userData.userXP);
         var _loc2_:Number = GalaxyModel.costsData.getFinalCostsPremium(_loc1_);
         this.unitPackageListItemMC.btn_instant.toolTipText = Constants_XML_Ids.TERMS_TT_PREMIUM_COMPLETE_VALUE + GalaxyToolTipManager.ID_PARAM_SEPERATOR + [String(_loc2_)].toString();
         this.premiumButton.premiumCosts = _loc1_;
      }
      
      private function setItemText() : void
      {
         textfieldManager.setText(this.unitPackageListItemMC.content.txt_amountInProgress,String(this.unitPackageSlotVO.amount) + Constants_Basic.LITTLECROSS);
         var _loc1_:GalaxyWorldObjectVO = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.UNITS,this.unitPackageSlotVO.wodId) as GalaxyWorldObjectVO;
         var _loc2_:BaseDefinitionComponent = _loc1_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         textfieldManager.saveAndSetText(this.unitPackageListItemMC.content.txt_type,_loc2_.baseID + Constants_XML_Ids.UNIT_NAME);
         this.unitPackageListItemMC.content.txt_type.x = this.unitPackageListItemMC.content.txt_amountInProgress.x + this.unitPackageListItemMC.content.txt_amountInProgress.textWidth + 4;
         var _loc3_:LevelComponent = _loc1_.getComponent(LevelComponent.TYPE) as LevelComponent;
         var _loc4_:int = _loc3_.level;
         textfieldManager.saveAndSetText(this.unitPackageListItemMC.content.txt_level,Constants_XML_Ids.TERMS_TT_STAGE,[_loc4_.toString()]);
         _loc1_.destroy();
      }
      
      override public function remove() : void
      {
         this.unitPackageListItemMC.btn_instant.removeEventListener(MouseEvent.CLICK,this.onClickInstant);
         this.unitPackageListItemMC.btn_cancel.removeEventListener(MouseEvent.CLICK,this.onClickCancel);
         this.unitPackageSlotVO.unitPackageSlotUpdateSignal.remove(this.refreshData);
         this.premiumButton.destroy();
      }
      
      override public function get hasItem() : Boolean
      {
         return this.unitPackageSlotVO.wodId > 0;
      }
      
      protected function get controller() : BasicController
      {
         return BasicController.getInstance();
      }
      
      public function get unitPackageSlotVO() : UnitConstructionSlotVO
      {
         return slotVO as UnitConstructionSlotVO;
      }
      
      private function get unitPackageListItemMC() : UnitShopConstructionListItem
      {
         return disp as UnitShopConstructionListItem;
      }
   }
}

