package com.goodgamestudios.galaxy.view.panels.spaceport
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.enums.bools.UseInstantEnum;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.controller.commandVO.spaceport.C2SGetStationsForPlayerVO;
   import com.goodgamestudios.galaxy.controller.commandVO.spaceport.C2SSendResourcesVO;
   import com.goodgamestudios.galaxy.controller.commandVO.station.C2SGetStationResourceVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.model.components.spaceport.SpaceportReceiverStationVO;
   import com.goodgamestudios.galaxy.outerspace.vo.IOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.view.GalaxyToolTipManager;
   import com.goodgamestudios.galaxy.view.components.GalaxyComboboxComponentSmallBlue;
   import com.goodgamestudios.galaxy.view.components.amount.GalaxyWOSelectAmountComponent;
   import com.goodgamestudios.galaxy.view.dialogs.building.GalaxyBuildingRepairAllDialog;
   import com.goodgamestudios.galaxy.view.dialogs.building.properties.GalaxyBuildingRepairAllDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.spaceport.GalaxySpacePortInstantCooldownDialog;
   import com.goodgamestudios.galaxy.view.dialogs.spaceport.properties.GalaxySpacePortInstantDialogProperties;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import com.goodgamestudios.galaxy.view.panels.IGalaxyConflictingPanel;
   import com.goodgamestudios.math.MathBase;
   import com.goodgamestudios.stringhelper.TextValide;
   import flash.display.DisplayObject;
   import flash.events.FocusEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.ui.Keyboard;
   
   public class GalaxySpacePortPanel extends GalaxyPanel implements IGalaxyConflictingPanel
   {
      
      public static const NAME:String = "GalaxySpacePortPanel";
      
      private static const BAR_SCALE_X_MODIFIER:Number = 2.189;
      
      private var senderDropdown:GalaxyComboboxComponentSmallBlue;
      
      private var receiverDropdown:GalaxyComboboxComponentSmallBlue;
      
      private var valueTitan:GalaxyWOSelectAmountComponent;
      
      private var valueSilicon:GalaxyWOSelectAmountComponent;
      
      private var valueEnergy:GalaxyWOSelectAmountComponent;
      
      private var premiumIncreases:int = 0;
      
      private var premiumButton:PremiumButtonModel;
      
      public function GalaxySpacePortPanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_SPACEPORT;
         this.premiumButton = new PremiumButtonModel(this.panel.btn_increase);
      }
      
      override protected function init() : void
      {
         super.init();
         loadBackGround(NAME);
         this.senderDropdown = new GalaxyComboboxComponentSmallBlue(this.panel.senderStations,"---");
         this.receiverDropdown = new GalaxyComboboxComponentSmallBlue(this.panel.receiverStations,"---");
         this.valueTitan = new GalaxyWOSelectAmountComponent(this.panel.titanAmountComponent);
         this.valueSilicon = new GalaxyWOSelectAmountComponent(this.panel.siliconAmountComponent);
         this.valueEnergy = new GalaxyWOSelectAmountComponent(this.panel.energyAmountComponent);
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         this.valueEnergy.changeAmountSignal.add(this.onChangeAmount);
         this.valueSilicon.changeAmountSignal.add(this.onChangeAmount);
         this.valueTitan.changeAmountSignal.add(this.onChangeAmount);
         GalaxyModel.spacePortData.receiverChangeSignal.add(this.updateReceiverlist);
         GalaxyModel.spacePortData.resourceChangeSignal.add(this.onUpdateResources);
         this.panel.txt_search.addEventListener(FocusEvent.FOCUS_IN,this.focusHandlerSearchField);
         this.panel.txt_search.addEventListener(FocusEvent.FOCUS_OUT,this.focusHandlerSearchField);
         this.senderDropdown.comboboxSelectItemSignal.add(this.onSelectSenderStation);
      }
      
      protected function focusHandlerSearchField(param1:FocusEvent) : void
      {
         if(param1.type == FocusEvent.FOCUS_IN)
         {
            textFieldManager.setText(this.panel.txt_search,"");
         }
         else
         {
            this.doReceiverSearch();
         }
      }
      
      private function onChangeAmount(param1:Number) : void
      {
         this.setTransportValues();
      }
      
      override public function hide() : void
      {
         layoutManager.unlockScreens();
         properties = null;
         super.hide();
      }
      
      override public function removeEventsOnHide() : void
      {
         super.removeEventsOnHide();
         this.valueEnergy.changeAmountSignal.remove(this.onChangeAmount);
         this.valueSilicon.changeAmountSignal.remove(this.onChangeAmount);
         this.valueTitan.changeAmountSignal.remove(this.onChangeAmount);
         GalaxyModel.spacePortData.receiverChangeSignal.remove(this.updateReceiverlist);
         GalaxyModel.spacePortData.resourceChangeSignal.remove(this.onUpdateResources);
         this.panel.txt_search.removeEventListener(FocusEvent.FOCUS_IN,this.focusHandlerSearchField);
         this.panel.txt_search.removeEventListener(FocusEvent.FOCUS_OUT,this.focusHandlerSearchField);
         this.senderDropdown.comboboxSelectItemSignal.remove(this.onSelectSenderStation);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.premiumButton.destroy();
      }
      
      private function onSelectSenderStation(param1:int) : void
      {
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SGetStationResourceVO({"SID":this.senderDropdown.selectedData.id}));
      }
      
      private function onUpdateResources() : void
      {
         this.setTransportValues();
      }
      
      override public function show() : void
      {
         super.show();
         layoutManager.lockScreens();
         this.setValuesFromModel();
         this.setTexts();
      }
      
      private function setValuesFromModel() : void
      {
         var _loc1_:IOuterSpaceObjectVO = null;
         var _loc2_:Object = null;
         this.senderDropdown.clearItems();
         for each(_loc1_ in GalaxyModel.userData.stationList.list)
         {
            _loc2_ = {
               "label":_loc1_.stationNameString,
               "data":{
                  "id":_loc1_.objectID,
                  "x":_loc1_.x,
                  "y":_loc1_.y
               }
            };
            this.senderDropdown.addItem(_loc2_);
         }
         this.senderDropdown.selectItemIndex(0);
         this.receiverDropdown.clearItems();
         this.receiverDropdown.selectItemIndex(0);
         this.receiverDropdown.enabled = false;
         textFieldManager.saveAndSetText(this.panel.txt_search,Constants_XML_Ids.TERMS_USER);
         if(this.props)
         {
            textFieldManager.setText(this.panel.txt_search,this.props.playerToSelect);
            this.doReceiverSearch();
         }
         this.premiumIncreases = 0;
         this.valueEnergy.setValues(0,GalaxyModel.spacePortData.getCapacity(this.senderDropdown.selectedData.id),false);
         this.valueSilicon.setValues(0,GalaxyModel.spacePortData.getCapacity(this.senderDropdown.selectedData.id),false);
         this.valueTitan.setValues(0,GalaxyModel.spacePortData.getCapacity(this.senderDropdown.selectedData.id),false);
         this.valueTitan.show();
         this.valueEnergy.show();
         this.valueSilicon.show();
         this.setTransportValues();
      }
      
      private function setTexts() : void
      {
         this.panel.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.panel.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
         this.panel.btn_increase.toolTipText = Constants_XML_Ids.TRANSPORT_TT_RESOURCE_CAPACITY_INCREASE;
         this.premiumButton.premiumCosts = SharedBalancing.SPACEPORT_INSTANT_CAPACITY_COSTS;
         this.panel.btn_increase.toolTipText = Constants_XML_Ids.TRANSPORT_TT_RESOURCE_CAPACITY_INCREASE + GalaxyToolTipManager.ID_PARAM_SEPERATOR + SharedBalancing.calcSpaceportInstantCapacity(GalaxyModel.spacePortData.getCapacity(this.senderDropdown.selectedData.id));
         textFieldManager.saveAndSetText(this.panel.btn_increase.textField,Constants_XML_Ids.TRANSPORT_BTN_RESOURCE_CAPACITY_INCREASE,[SharedBalancing.calcSpaceportInstantCapacity(GalaxyModel.spacePortData.getCapacity(this.senderDropdown.selectedData.id))]);
         textFieldManager.saveAndSetText(this.panel.txt_costTitle,Constants_XML_Ids.TERMS_COPY_COST);
         textFieldManager.saveAndSetText(this.panel.txt_availableCapacity,Constants_XML_Ids.TRANSPORT_COPY_RESOURCE_CAPACITY);
         textFieldManager.saveAndSetText(this.panel.txt_title,Constants_XML_Ids.TRANSPORT_TITLE_RESOURCE);
         textFieldManager.saveAndSetText(this.panel.txt_distance,Constants_XML_Ids.TRANSPORT_COPY_RECEIVER_BASE_DISTANCE,["---"]);
         if(this.panel.txt_distanceValue)
         {
            this.panel.txt_distanceValue.visible = false;
         }
         textFieldManager.saveAndSetText(this.panel.txt_sender,Constants_XML_Ids.MAILMENU_COPY_SENDER);
         textFieldManager.saveAndSetText(this.panel.txt_receiver,Constants_XML_Ids.MAILMENU_COPY_RECEIVER);
         textFieldManager.saveAndSetText(this.panel.btn_send.textField,Constants_XML_Ids.TRANSPORT_BTN_RESOURCE_SEND);
         this.panel.icon_energy.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_ENERGY;
         this.panel.icon_energy_cost.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_ENERGY;
         this.panel.icon_titan.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_TITAN;
         this.panel.icon_silicon.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_SILICON;
         this.panel.icon_isFull.toolTipText = Constants_XML_Ids.TRANSPORT_COPY_RESOURCE_CAPACITY_FULL;
         this.panel.btn_send.toolTipText = Constants_XML_Ids.TRANSPORT_TT_RESOURCE_SEND_LOCKED_NOVALUE;
         this.panel.btn_searchReceiver.toolTipText = GenericTextIds.BUTTON_SEARCH;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.target is BasicButton && !(param1.target as BasicButton).enabled)
         {
            return;
         }
         switch(param1.target)
         {
            case this.panel.btn_close:
               this.hide();
               break;
            case this.panel.btn_increase:
               this.increasePremiumCapacity();
               break;
            case this.panel.btn_searchReceiver:
               this.doReceiverSearch();
               break;
            case this.panel.btn_send:
               this.checkSpaceportOperability();
               break;
            case this.panel.btn_help:
               showSimpleHelpDialog(NAME);
         }
      }
      
      private function checkSpaceportOperability() : void
      {
         if(GalaxyModel.stationData.isSpaceportInRepairProgress)
         {
            this.hide();
            layoutManager.showDialog(GalaxyBuildingRepairAllDialog.NAME,new GalaxyBuildingRepairAllDialogProperties());
            return;
         }
         if(GalaxyModel.spacePortData.isCooldownActive(this.senderDropdown.selectedData.id))
         {
            layoutManager.showDialog(GalaxySpacePortInstantCooldownDialog.NAME,new GalaxySpacePortInstantDialogProperties(this.useInstantCD,this.senderDropdown.selectedData.id));
            return;
         }
         this.onSendResources(UseInstantEnum.DontUse);
      }
      
      private function useInstantCD() : void
      {
         this.onSendResources(UseInstantEnum.Use);
      }
      
      private function onSendResources(param1:UseInstantEnum) : void
      {
         var _loc2_:int = int(this.senderDropdown.selectedData.id);
         var _loc3_:int = int(this.receiverDropdown.selectedData.id);
         var _loc4_:Object = {
            "SSI":_loc2_,
            "DSI":_loc3_,
            "AT":this.valueTitan.currentAmount,
            "AS":this.valueSilicon.currentAmount,
            "AE":this.valueEnergy.currentAmount,
            "PICO":param1.bool,
            "PIC":this.premiumIncreases
         };
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SSendResourcesVO(_loc4_));
         this.hide();
      }
      
      private function doReceiverSearch() : void
      {
         var _loc1_:String = TextValide.getValideSmartFoxText(this.panel.txt_search.text);
         textFieldManager.setText(this.panel.txt_search,_loc1_);
         var _loc2_:Object = {"PN":_loc1_};
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SGetStationsForPlayerVO(_loc2_));
      }
      
      private function increasePremiumCapacity() : void
      {
         ++this.premiumIncreases;
         this.setTransportValues();
      }
      
      private function get panel() : SpacePortPanel
      {
         return disp as SpacePortPanel;
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            super.updatePosition();
            disp.y = disp.stage.stageHeight * 0.5;
            disp.x = disp.stage.stageWidth * 0.5;
         }
      }
      
      private function setTransportValues() : void
      {
         var _loc1_:int = int(this.senderDropdown.selectedData.id);
         var _loc2_:Number = GalaxyModel.spacePortData.getCapacity(_loc1_);
         var _loc3_:Number = SharedBalancing.calcSpaceportInstantCapacity(GalaxyModel.spacePortData.getCapacity(_loc1_)) * this.premiumIncreases;
         var _loc4_:Number = this.valueTitan.currentAmount + this.valueEnergy.currentAmount + this.valueSilicon.currentAmount;
         var _loc5_:Number = _loc2_ + _loc3_ - _loc4_;
         var _loc6_:Number = _loc4_ / (_loc2_ + _loc3_);
         this.panel.bar_filling.scaleX = _loc6_ * BAR_SCALE_X_MODIFIER;
         if(_loc5_ > 0)
         {
            this.panel.icon_isFull.visible = false;
         }
         else
         {
            this.panel.icon_isFull.visible = true;
         }
         this.valueTitan.setMinMaxValues(0,Math.min(GalaxyModel.spacePortData.titan,this.valueTitan.currentAmount + _loc5_),false);
         if(Math.min(GalaxyModel.spacePortData.titan,this.valueTitan.currentAmount + _loc5_) <= this.valueTitan.currentAmount)
         {
            this.valueTitan.setLockedText(Constants_XML_Ids.TRANSPORT_COPY_RESOURCE_CAPACITY_FULL);
         }
         this.valueEnergy.setMinMaxValues(0,Math.min(GalaxyModel.spacePortData.energy,this.valueEnergy.currentAmount + _loc5_),false);
         if(Math.min(GalaxyModel.spacePortData.energy,this.valueEnergy.currentAmount + _loc5_) <= this.valueEnergy.currentAmount)
         {
            this.valueEnergy.setLockedText(Constants_XML_Ids.TRANSPORT_COPY_RESOURCE_CAPACITY_FULL);
         }
         this.valueSilicon.setMinMaxValues(0,Math.min(GalaxyModel.spacePortData.silicon,this.valueSilicon.currentAmount + _loc5_),false);
         if(Math.min(GalaxyModel.spacePortData.silicon,this.valueSilicon.currentAmount + _loc5_) <= this.valueSilicon.currentAmount)
         {
            this.valueSilicon.setLockedText(Constants_XML_Ids.TRANSPORT_COPY_RESOURCE_CAPACITY_FULL);
         }
         textFieldManager.setText(this.panel.txt_availableCapacityAmount,_loc4_ + " / " + (_loc2_ + _loc3_));
         this.validateValues();
      }
      
      private function validateValues() : void
      {
         var _loc1_:Boolean = true;
         this.panel.btn_send.toolTipText = Constants_XML_Ids.TRANSPORT_TT_RESOURCE_SEND_LOCKED_RECEIVER;
         if(this.valueEnergy.currentAmount + this.valueSilicon.currentAmount + this.valueTitan.currentAmount < 1)
         {
            this.panel.btn_send.toolTipText = Constants_XML_Ids.TRANSPORT_TT_RESOURCE_SEND_LOCKED_NOVALUE;
            _loc1_ = false;
         }
         if(!this.hasValidReceiver)
         {
            _loc1_ = false;
            textFieldManager.setText(this.panel.txt_costAmount,"---");
         }
         else
         {
            this.calculateCosts();
         }
         if(_loc1_)
         {
            this.panel.btn_send.enableButton = true;
            this.panel.btn_send.toolTipText = Constants_XML_Ids.TRANSPORT_TT_RESOURCE_SEND;
         }
         else
         {
            this.panel.btn_send.enableButton = false;
         }
      }
      
      private function updateReceiverlist() : void
      {
         var _loc3_:SpaceportReceiverStationVO = null;
         var _loc4_:Object = null;
         this.receiverDropdown.clearItems();
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         for each(_loc3_ in GalaxyModel.spacePortData.receiverStations)
         {
            _loc4_ = {
               "label":_loc3_.stationName,
               "data":{
                  "id":_loc3_.stationId,
                  "x":_loc3_.stationX,
                  "y":_loc3_.stationY
               }
            };
            this.receiverDropdown.addItem(_loc4_);
            if(Boolean(this.props) && _loc3_.stationId == this.props.stationIdToSelect)
            {
               _loc2_ = _loc1_;
            }
            _loc1_++;
         }
         this.receiverDropdown.selectItemIndex(_loc2_);
         this.receiverDropdown.enabled = true;
         this.validateValues();
      }
      
      private function calculateCosts() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Point = null;
         var _loc4_:Point = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         if(this.senderDropdown.itemData.length > 0 && this.receiverDropdown.itemData.length > 0)
         {
            _loc1_ = int(this.senderDropdown.selectedData.id);
            _loc2_ = int(this.receiverDropdown.selectedData.id);
            _loc3_ = new Point(this.senderDropdown.selectedData.x,this.senderDropdown.selectedData.y);
            _loc4_ = new Point(this.receiverDropdown.selectedData.x,this.receiverDropdown.selectedData.y);
            _loc5_ = Point.distance(_loc3_,_loc4_);
            _loc6_ = Constants_Outerspace.getMapPositionToThreeDigitsDistance(_loc5_);
            _loc7_ = SharedBalancing.calcTransportEnergyCosts(this.valueTitan.currentAmount + this.valueEnergy.currentAmount + this.valueSilicon.currentAmount,_loc5_,GalaxyModel.spacePortData.getCapacity(_loc1_));
            _loc8_ = GalaxyModel.spacePortData.energy;
            if(_loc8_ < this.valueEnergy.currentAmount + _loc7_)
            {
               this.valueEnergy.setMinMaxValues(0,_loc8_ - _loc7_,false);
               this.valueEnergy.setLockedText(Constants_XML_Ids.TRANSPORT_COPY_RESOURCE_CAPACITY_FULL);
            }
            textFieldManager.saveAndSetText(this.panel.txt_distance,Constants_XML_Ids.TRANSPORT_COPY_RECEIVER_BASE_DISTANCE,[MathBase.round(_loc6_,1)]);
            textFieldManager.setText(this.panel.txt_costAmount,String(_loc7_));
         }
         else
         {
            textFieldManager.setText(this.panel.txt_distanceValue,"---");
            textFieldManager.setText(this.panel.txt_costAmount,"---");
         }
      }
      
      override protected function onKeyUp(param1:KeyboardEvent) : void
      {
         super.onKeyUp(param1);
         if(param1.target == this.panel.txt_search)
         {
            if(param1.keyCode == Keyboard.ENTER)
            {
               this.doReceiverSearch();
            }
         }
      }
      
      private function get hasValidReceiver() : Boolean
      {
         var _loc1_:int = this.receiverDropdown.selectedData ? int(this.receiverDropdown.selectedData.id) : -1;
         var _loc2_:int = this.senderDropdown.selectedData ? int(this.senderDropdown.selectedData.id) : -1;
         return this.panel.txt_search.text != "" && GalaxyModel.spacePortData.receiverStations.length > 0 && _loc1_ != _loc2_;
      }
      
      public function get blockRingMenu() : Boolean
      {
         return true;
      }
      
      private function get props() : GalaxySpacePortPanelProperties
      {
         return properties as GalaxySpacePortPanelProperties;
      }
   }
}

