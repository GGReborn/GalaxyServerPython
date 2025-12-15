package com.goodgamestudios.galaxy.view.panels.management.components
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyScrollItem;
   import com.goodgamestudios.galaxy.outerspace.vo.IOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.outerspace.vo.InteractiveOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.view.GalaxyToolTipManager;
   import com.goodgamestudios.galaxy.view.dialogs.management.GalaxyChangeStationNameDialog;
   import com.goodgamestudios.galaxy.view.dialogs.management.GalaxyManagementRepairAllBuildingsDialog;
   import com.goodgamestudios.galaxy.view.dialogs.management.properties.GalaxyChangeBaseNameDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.management.properties.GalaxyManagementRepairAllBuildingsDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.GalaxyTimeStringHelper;
   import com.goodgamestudios.galaxy.view.panels.premiumshop.GalaxyPremiumShopPanel;
   import com.goodgamestudios.galaxy.view.panels.premiumshop.properties.GalaxyPremiumShopPanelProperties;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyStationListItem extends GalaxyScrollItem
   {
      
      public function GalaxyStationListItem(param1:MovieClip)
      {
         super(param1);
      }
      
      override protected function customFillItem() : void
      {
         var _loc2_:IOuterSpaceObjectVO = null;
         super.customFillItem();
         var _loc1_:GalaxyStationScrollItemVO = scrollItemVO as GalaxyStationScrollItemVO;
         _loc2_ = _loc1_.stationVO;
         textfieldManager.setText(this.item.txt_stationName,_loc2_.stationNameString,false);
         this.setBtnStates(_loc2_);
         this.item.icon_type.mouseChildren = false;
         if(GalaxyModel.userData.stationList.isMainStation(_loc2_.objectID))
         {
            this.item.icon_type.toolTipText = Constants_XML_Ids.TERMS_BASE_MAIN;
         }
         else
         {
            this.item.icon_type.toolTipText = Constants_XML_Ids.TERMS_BASE_COLONY;
         }
      }
      
      override public function hide() : void
      {
         this.removeEventsOnHide();
         super.hide();
      }
      
      override public function show() : void
      {
         super.show();
         this.addEventsOnShow();
      }
      
      private function addEventsOnShow() : void
      {
         var _loc1_:GalaxyStationScrollItemVO = scrollItemVO as GalaxyStationScrollItemVO;
         var _loc2_:IOuterSpaceObjectVO = _loc1_.stationVO;
         _loc2_.remainingShieldTimeSignal.add(this.onChangeShieldTime);
      }
      
      private function removeEventsOnHide() : void
      {
         var _loc1_:GalaxyStationScrollItemVO = scrollItemVO as GalaxyStationScrollItemVO;
         if(!_loc1_)
         {
            return;
         }
         var _loc2_:IOuterSpaceObjectVO = _loc1_.stationVO;
         _loc2_.remainingShieldTimeSignal.remove(this.onChangeShieldTime);
      }
      
      private function setBtnStates(param1:IOuterSpaceObjectVO) : void
      {
         this.setRepairBtn(param1);
         this.setShieldBtn(param1);
         this.setEditNameBtn(param1);
      }
      
      private function setEditNameBtn(param1:IOuterSpaceObjectVO) : void
      {
         this.item.btn_change_name.enableButton = true;
         if(GalaxyModel.userData.stationList.isMainStation(param1.objectID))
         {
            this.item.btn_change_name.toolTipText = Constants_XML_Ids.MANAGEMENTMENU_TT_BASE_NAME_CHANGE;
         }
         else
         {
            this.item.btn_change_name.toolTipText = Constants_XML_Ids.MANAGEMENTMENU_TT_COLONY_NAME_CHANGE;
         }
      }
      
      private function setRepairBtn(param1:IOuterSpaceObjectVO) : void
      {
         if(param1.isRepairingBuildings)
         {
            this.item.btn_repair_all.enableButton = true;
            this.item.btn_repair_all.toolTipText = Constants_XML_Ids.MANAGEMENTMENU_TT_REPAIR_ALL;
         }
         else
         {
            this.item.btn_repair_all.toolTipText = Constants_XML_Ids.MANAGEMENTMENU_TT_REPAIR_ALL_LOCKED;
            this.item.btn_repair_all.enableButton = false;
         }
      }
      
      private function setShieldBtn(param1:IOuterSpaceObjectVO) : void
      {
         var _loc2_:* = GalaxyModel.stationData.stationID == param1.objectID;
         var _loc3_:Boolean = param1.isShieldProtected;
         if(_loc2_)
         {
            this.item.btn_shield_protection.enableButton = true;
         }
         else
         {
            this.item.btn_shield_protection.enableButton = false;
         }
         if(_loc3_)
         {
            this.item.btn_shield_protection.lamp.gotoAndStop(2);
         }
         else
         {
            this.item.btn_shield_protection.lamp.gotoAndStop(1);
         }
         var _loc4_:int = InteractiveOuterSpaceObjectVO(param1).remainingShieldTime;
         var _loc5_:String = GalaxyTimeStringHelper.getToolTipTime(_loc4_);
         if(_loc2_ && _loc3_)
         {
            this.item.btn_shield_protection.toolTipText = Constants_XML_Ids.MANAGEMENTMENU_TT_SHIELD_ACTIVE + GalaxyToolTipManager.ID_PARAM_SEPERATOR + [_loc5_].toString();
         }
         else if(_loc2_ && !_loc3_)
         {
            this.item.btn_shield_protection.toolTipText = Constants_XML_Ids.MANAGEMENTMENU_TT_SHIELD_INACTIVE;
         }
         else if(!_loc2_ && _loc3_)
         {
            this.item.btn_shield_protection.toolTipText = Constants_XML_Ids.MANAGEMENTMENU_TT_SHIELD_ACTIVE + GalaxyToolTipManager.ID_PARAM_SEPERATOR + [_loc5_].toString();
         }
         else if(!_loc2_ && !_loc3_)
         {
            this.item.btn_shield_protection.toolTiptext = Constants_XML_Ids.MANAGEMENTMENU_TT_SHIELD_WRONG_BASE_LOCKED;
         }
      }
      
      private function onChangeShieldTime(param1:String) : void
      {
         var _loc2_:GalaxyStationScrollItemVO = scrollItemVO as GalaxyStationScrollItemVO;
         var _loc3_:IOuterSpaceObjectVO = _loc2_.stationVO;
         this.setShieldBtn(_loc3_);
      }
      
      override protected function onMouseClick(param1:MouseEvent) : void
      {
         var _loc2_:GalaxyPremiumShopPanelProperties = null;
         super.onMouseClick(param1);
         if(param1.target is BasicButton && (param1.target as BasicButton).enabled == false)
         {
            return;
         }
         switch(param1.target)
         {
            case this.item.btn_shield_protection:
               _loc2_ = new GalaxyPremiumShopPanelProperties(Constants_Basic.PREMIUM_CONSUMABLES);
               layoutManager.showPanel(GalaxyPremiumShopPanel.NAME,_loc2_);
               break;
            case this.item.btn_repair_all:
               this.onRepairStation();
               break;
            case this.item.btn_change_name:
               this.onChangeName();
         }
      }
      
      private function onRepairStation() : void
      {
         var _loc1_:GalaxyStationScrollItemVO = scrollItemVO as GalaxyStationScrollItemVO;
         var _loc2_:IOuterSpaceObjectVO = _loc1_.stationVO;
         var _loc3_:GalaxyManagementRepairAllBuildingsDialogProperties = new GalaxyManagementRepairAllBuildingsDialogProperties();
         _loc3_.stationVO = _loc2_;
         layoutManager.showDialog(GalaxyManagementRepairAllBuildingsDialog.NAME,_loc3_);
      }
      
      private function onChangeName() : void
      {
         var _loc1_:GalaxyStationScrollItemVO = scrollItemVO as GalaxyStationScrollItemVO;
         var _loc2_:IOuterSpaceObjectVO = _loc1_.stationVO;
         var _loc3_:GalaxyChangeBaseNameDialogProperties = new GalaxyChangeBaseNameDialogProperties();
         _loc3_.stationVO = _loc2_;
         layoutManager.showDialog(GalaxyChangeStationNameDialog.NAME,_loc3_);
      }
      
      override public function remove() : void
      {
         var _loc1_:GalaxyStationScrollItemVO = scrollItemVO as GalaxyStationScrollItemVO;
         if(!_loc1_)
         {
            return;
         }
         var _loc2_:IOuterSpaceObjectVO = _loc1_.stationVO;
         _loc2_.remainingShieldTimeSignal.remove(this.onChangeShieldTime);
         super.remove();
      }
      
      override public function reset() : void
      {
         var _loc1_:GalaxyStationScrollItemVO = scrollItemVO as GalaxyStationScrollItemVO;
         if(!_loc1_)
         {
            return;
         }
         var _loc2_:IOuterSpaceObjectVO = _loc1_.stationVO;
         _loc2_.remainingShieldTimeSignal.remove(this.onChangeShieldTime);
         super.reset();
      }
      
      private function get item() : StationManagmentListItem
      {
         return disp as StationManagmentListItem;
      }
   }
}

