package com.goodgamestudios.galaxy.view.panels.battle.list
{
   import com.goodgamestudios.basic.view.BasicToolTipManager;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.shop.C2SBuyDefenseWeaponVO;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.view.components.wolist.BasicWOListComponent;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyUnitAdvancedToolTip;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyUnitAdvancedToolTipPropertie;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.AmountComponent;
   import com.goodgamestudios.galaxy.world.vo.component.CoolDownComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.galaxy.world.vo.component.SizeComponent;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyBattleUnitSelectionWOListComponent extends BasicWOListComponent
   {
      
      public static const ITEMSPERPAGE:int = 7;
      
      private const MAX_WIDTH:int = 70;
      
      private const MAX_HEIGHT:int = 70;
      
      public function GalaxyBattleUnitSelectionWOListComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override public function removeEventsOnHide() : void
      {
         this.removeListeners();
         super.removeEventsOnHide();
      }
      
      override protected function initItem(param1:MovieClip, param2:GalaxyWorldObjectVO) : void
      {
         var _loc3_:BattleUnitSelectionPanelItem = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:SizeComponent = null;
         var _loc10_:int = 0;
         var _loc11_:* = null;
         var _loc12_:ShopComponent = null;
         var _loc13_:CoolDownComponent = null;
         super.initItem(param1,param2);
         _loc3_ = param1 as BattleUnitSelectionPanelItem;
         if(param2.group == GalaxyWorldObjectCreator.GROUP_UNIT)
         {
            _loc4_ = GalaxyModel.battleData.getUnitAmountOnBattleStart(param2.wodId);
            _loc5_ = int(GalaxyModel.battleData.unitsSelected[param2.wodId]);
            _loc6_ = GalaxyModel.battleData.getAmountofFightingUnits(param2.wodId);
            _loc7_ = _loc5_ + _loc6_;
            textfieldManager.setText(_loc3_.txt_amount,_loc7_ + " / " + _loc4_);
            _loc8_ = GalaxyModel.battleData.freeCapacity;
            _loc9_ = param2.getComponent(SizeComponent.TYPE) as SizeComponent;
            _loc10_ = Math.floor(_loc8_ / _loc9_.size);
            _loc10_ = Math.min(_loc10_,_loc4_ - _loc6_ - _loc5_);
            _loc3_.btn_max.visible = _loc3_.btn_minus.visible = true;
            textfieldManager.saveAndSetText(_loc3_.btn_max.textField,Constants_XML_Ids.BUTTONS_BTN_MAX_VALUE,[_loc10_]);
            if(_loc10_ == 0)
            {
               _loc3_.btn_max.enableButton = false;
               _loc3_.btn_max.toolTipText = Constants_XML_Ids.ATTACK_TT_MAX_VALUE_LOCKED_PORTAL_CAPACITY;
            }
            else
            {
               _loc3_.btn_max.enableButton = true;
               _loc3_.btn_max.toolTipText = Constants_XML_Ids.TERMS_TT_MAX_VALUE;
            }
            if(GalaxyModel.tutorialData.active)
            {
               _loc3_.btn_minus.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
               _loc3_.btn_minus.enableButton = false;
               _loc3_.btn_max.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
               _loc3_.btn_max.enableButton = false;
            }
            else
            {
               _loc3_.btn_minus.toolTipText = Constants_XML_Ids.TERMS_TT_ELEMENT_SUBTRACT;
               _loc3_.btn_minus.enableButton = true;
            }
            _loc11_ = param2.name + "_" + param2.type + "_Preview";
            WodPicHelper.addWodPicWithClassName(_loc11_,_loc3_.mc_contentHolder.mc_content,this.MAX_WIDTH,this.MAX_HEIGHT);
         }
         else
         {
            if(param2.group != GalaxyWorldObjectCreator.GROUP_DISTANCEWEAPON)
            {
               throw new Error("WRONG worldVO.group " + param2.group);
            }
            textfieldManager.setText(_loc3_.mc_contentHolder.txt_amount,"");
            _loc3_.btn_max.visible = _loc3_.btn_minus.visible = false;
            textfieldManager.setText(_loc3_.mc_contentHolder.txt_amount,GalaxyModel.globalInventory.getInventoryAmountByWodId(param2.wodId).toString());
            _loc12_ = param2.getComponent(ShopComponent.TYPE) as ShopComponent;
            _loc13_ = param2.getComponent(CoolDownComponent.TYPE) as CoolDownComponent;
            if(_loc13_)
            {
               if(!_loc13_.coolDownChangeSignal.hasListener(this.onChangeCoolDown))
               {
                  _loc13_.coolDownChangeSignal.add(this.onChangeCoolDown);
               }
               _loc13_.dependingWeapon = param2.wodId;
            }
            if(Math.ceil(_loc12_.modifiedCostPremium) > 0)
            {
               _loc3_.btn_premium.visible = true;
               _loc3_.btn_premium.toolTipText = "costs premium : " + Math.ceil(_loc12_.modifiedCostPremium);
            }
         }
         _loc3_.mouseChildren = true;
         _loc3_.txt_amount.mouseEnabled = false;
         _loc3_.buttonMode = _loc3_.useHandCursor = true;
      }
      
      private function onChangeCoolDown(param1:CoolDownComponent) : void
      {
         var _loc3_:BattleUnitSelectionPanelItem = null;
         var _loc2_:int = 0;
         while(_loc2_ < this.itemsPerPage)
         {
            _loc3_ = this.getItem(_loc2_) as BattleUnitSelectionPanelItem;
            if(_loc3_.wodId == param1.dependingWeapon)
            {
               if(param1.isRunning)
               {
                  _loc3_.coolDown.visible = true;
                  textfieldManager.setText(_loc3_.coolDown.txt_time,TimeStringHelper.getShortTimeStringBySeconds(param1.progressTimeLeftInSeconds,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT));
               }
               else
               {
                  _loc3_.coolDown.visible = false;
               }
            }
            _loc2_++;
         }
      }
      
      override protected function getItem(param1:int) : MovieClip
      {
         return list["i" + param1] as BattleUnitSelectionPanelItem;
      }
      
      override public function changeCategory(param1:String) : void
      {
         if(currentCategory == param1)
         {
            return;
         }
         this.removeListeners();
         currentPage = 0;
         currentCategory = param1;
         fillItemsByGroup();
      }
      
      private function sortOnSortId(param1:GalaxyWorldObjectVO, param2:GalaxyWorldObjectVO) : int
      {
         var _loc3_:ShopComponent = param1.getComponent(ShopComponent.TYPE) as ShopComponent;
         var _loc4_:ShopComponent = param2.getComponent(ShopComponent.TYPE) as ShopComponent;
         var _loc5_:int = _loc3_.sortId;
         var _loc6_:int = _loc4_.sortId;
         if(_loc5_ < _loc6_)
         {
            return -1;
         }
         if(_loc5_ > _loc6_)
         {
            return 1;
         }
         return 0;
      }
      
      private function removeListeners() : void
      {
         var _loc1_:CoolDownComponent = null;
         var _loc2_:GalaxyWorldObjectVO = null;
         for each(_loc2_ in GalaxyModel.distanceWeaponData.weapons)
         {
            _loc1_ = _loc2_.getComponent(CoolDownComponent.TYPE) as CoolDownComponent;
            if(_loc1_)
            {
               _loc1_.coolDownChangeSignal.remove(this.onChangeCoolDown);
            }
         }
      }
      
      override public function getFilteredShopList() : Vector.<GalaxyWorldObjectVO>
      {
         var _loc1_:Vector.<GalaxyWorldObjectVO> = new Vector.<GalaxyWorldObjectVO>();
         switch(currentCategory)
         {
            case Constants_Basic.UNIT_CATEGORY_UNIT:
               _loc1_ = this.getUnitsOnBattleStart();
               break;
            case Constants_Basic.UNIT_CATEGORY_RANGED_WEAPON:
               _loc1_ = GalaxyModel.distanceWeaponData.weapons;
               break;
            default:
               throw new Error("Unknown category");
         }
         _loc1_.sort(this.sortOnSortId);
         return _loc1_;
      }
      
      private function getUnitsOnBattleStart() : Vector.<GalaxyWorldObjectVO>
      {
         var _loc3_:int = 0;
         var _loc4_:GalaxyWorldObjectVO = null;
         var _loc1_:Vector.<GalaxyWorldObjectVO> = new Vector.<GalaxyWorldObjectVO>();
         var _loc2_:Vector.<int> = GalaxyModel.battleData.getUnitListOnBattleStart();
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.UNITS,_loc3_) as GalaxyWorldObjectVO;
            _loc1_.push(_loc4_);
         }
         return _loc1_;
      }
      
      private function filterUnits(param1:Vector.<GalaxyWorldObjectVO>) : Vector.<GalaxyWorldObjectVO>
      {
         var _loc3_:GalaxyWorldObjectVO = null;
         var _loc4_:AmountComponent = null;
         var _loc2_:Vector.<GalaxyWorldObjectVO> = new Vector.<GalaxyWorldObjectVO>();
         for each(_loc3_ in param1)
         {
            if(GalaxyModel.tutorialData.active)
            {
               if(GalaxyModel.tutorialData.currentStep.toCreateElementWodId == _loc3_.wodId)
               {
                  _loc2_.push(_loc3_);
               }
            }
            else
            {
               _loc4_ = _loc3_.getComponent(AmountComponent.TYPE) as AmountComponent;
               if((Boolean(_loc4_)) && _loc4_.amount > 0)
               {
                  _loc2_.push(_loc3_);
               }
            }
         }
         return _loc2_;
      }
      
      private function showUnitTooltip(param1:BattleUnitSelectionPanelItem) : void
      {
         var _loc2_:BattleUnitSelectionPanelItem = param1 as BattleUnitSelectionPanelItem;
         var _loc3_:GalaxyWorldObjectVO = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.UNITS,_loc2_.wodId) as GalaxyWorldObjectVO;
         var _loc4_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc4_.advancedTooltipID = GalaxyUnitAdvancedToolTip.NAME;
         var _loc5_:GalaxyUnitAdvancedToolTipPropertie = new GalaxyUnitAdvancedToolTipPropertie(_loc3_);
         _loc5_.amount = GalaxyModel.battleData.getUnitAmountOnBattleStart(param1.wodId);
         _loc4_.advancedTooltipProperties = _loc5_;
         layoutManager.tooltipManager.showAdvancedTooltip(_loc4_,_loc2_);
      }
      
      override protected function onMouseOut(param1:MouseEvent) : void
      {
         if(BasicToolTipManager.TOOLTIP_LABEL in param1.target && param1.target is Btn_Premium)
         {
            super.onMouseOut(param1);
            this.showUnitTooltip((param1.target as MovieClip).parent as BattleUnitSelectionPanelItem);
         }
      }
      
      override protected function onRollOverItem(param1:MouseEvent) : void
      {
         super.onRollOver(param1);
         (param1.target as BattleUnitSelectionPanelItem).bg.gotoAndStop(2);
         this.showUnitTooltip(param1.target as BattleUnitSelectionPanelItem);
      }
      
      override protected function onRollOutItem(param1:MouseEvent) : void
      {
         super.onRollOut(param1);
         (param1.target as BattleUnitSelectionPanelItem).bg.gotoAndStop(1);
         layoutManager.tooltipManager.hideAdvancedTooltip();
      }
      
      override protected function onMouseDown(param1:MouseEvent) : void
      {
         if(locked)
         {
            return;
         }
         if(param1.target is BasicButton && (!(param1.target as BasicButton).enabled || (param1.target as BasicButton).isSelected))
         {
            return;
         }
         switch(param1.target)
         {
            case this.unitSelectionList.i0:
            case this.unitSelectionList.i1:
            case this.unitSelectionList.i2:
            case this.unitSelectionList.i3:
            case this.unitSelectionList.i4:
            case this.unitSelectionList.i5:
            case this.unitSelectionList.i6:
               (param1.target as BattleUnitSelectionPanelItem).bg.gotoAndStop(3);
         }
         super.onMouseDown(param1);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:BattleUnitSelectionPanelItem = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:Object = null;
         if(locked)
         {
            return;
         }
         if(param1.target is BasicButton && (!(param1.target as BasicButton).enabled || (param1.target as BasicButton).isSelected))
         {
            return;
         }
         switch(param1.target)
         {
            case this.unitSelectionList.i0:
            case this.unitSelectionList.i1:
            case this.unitSelectionList.i2:
            case this.unitSelectionList.i3:
            case this.unitSelectionList.i4:
            case this.unitSelectionList.i5:
            case this.unitSelectionList.i6:
               _loc2_ = param1.target as BattleUnitSelectionPanelItem;
               _loc3_ = int(_loc2_.wodId);
               if(currentCategory == Constants_Basic.UNIT_CATEGORY_UNIT)
               {
                  GalaxyModel.battleData.addUnitToSelected(_loc3_);
                  break;
               }
               GalaxyModel.battleData.selectDistanceWeapon(_loc3_);
               break;
            case this.unitSelectionList.i0.btn_max:
            case this.unitSelectionList.i1.btn_max:
            case this.unitSelectionList.i2.btn_max:
            case this.unitSelectionList.i3.btn_max:
            case this.unitSelectionList.i4.btn_max:
            case this.unitSelectionList.i5.btn_max:
            case this.unitSelectionList.i6.btn_max:
               _loc2_ = (param1.target as DisplayObject).parent as BattleUnitSelectionPanelItem;
               _loc3_ = int(_loc2_.wodId);
               _loc4_ = GalaxyModel.battleData.getUnitAmountOnBattleStart(_loc3_);
               _loc5_ = GalaxyModel.battleData.unitsSelected[_loc3_] ? int(GalaxyModel.battleData.unitsSelected[_loc3_]) : 0;
               _loc6_ = GalaxyModel.battleData.getAmountofFightingUnits(_loc3_);
               _loc7_ = _loc4_ - (_loc5_ + _loc6_);
               GalaxyModel.battleData.addUnitToSelected(_loc3_,_loc7_);
               break;
            case this.unitSelectionList.i0.btn_minus:
            case this.unitSelectionList.i1.btn_minus:
            case this.unitSelectionList.i2.btn_minus:
            case this.unitSelectionList.i3.btn_minus:
            case this.unitSelectionList.i4.btn_minus:
            case this.unitSelectionList.i5.btn_minus:
            case this.unitSelectionList.i6.btn_minus:
               _loc2_ = (param1.target as DisplayObject).parent as BattleUnitSelectionPanelItem;
               _loc3_ = int(_loc2_.wodId);
               GalaxyModel.battleData.removeUnitFromSelected(_loc3_);
               break;
            case this.unitSelectionList.i0.btn_premium:
            case this.unitSelectionList.i1.btn_premium:
            case this.unitSelectionList.i2.btn_premium:
            case this.unitSelectionList.i3.btn_premium:
            case this.unitSelectionList.i4.btn_premium:
            case this.unitSelectionList.i5.btn_premium:
            case this.unitSelectionList.i6.btn_premium:
               _loc2_ = (param1.target as DisplayObject).parent as BattleUnitSelectionPanelItem;
               _loc3_ = int(_loc2_.wodId);
               _loc8_ = {"WID":_loc3_};
               GalaxyModel.smartfoxClient.sendCommandVO(new C2SBuyDefenseWeaponVO(_loc8_));
         }
         super.onClick(param1);
      }
      
      protected function get unitSelectionList() : BattleUnitSelectionPanelList
      {
         return disp as BattleUnitSelectionPanelList;
      }
      
      override protected function get itemsPerPage() : int
      {
         return ITEMSPERPAGE;
      }
   }
}

