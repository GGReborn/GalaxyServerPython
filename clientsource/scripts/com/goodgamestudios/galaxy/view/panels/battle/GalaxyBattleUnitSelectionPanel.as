package com.goodgamestudios.galaxy.view.panels.battle
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_Tutorial;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.components.battle.GalaxyBattleDistanceWeaponSelectionSlotComponent;
   import com.goodgamestudios.galaxy.view.components.battle.GalaxyBattleUnitSelectionCapacityComponent;
   import com.goodgamestudios.galaxy.view.components.battle.IBattleSelectionCapacityComponent;
   import com.goodgamestudios.galaxy.view.helper.SortButtonVO;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import com.goodgamestudios.galaxy.view.panels.battle.list.GalaxyBattleUnitSelectionWOListComponent;
   import com.gskinner.motion.GTweener;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   
   public class GalaxyBattleUnitSelectionPanel extends GalaxyPanel
   {
      
      public static const NAME:String = "GalaxyBattleUnitSelectionPanel";
      
      private var currentCategory:String;
      
      public var unitSelectionList:GalaxyBattleUnitSelectionWOListComponent;
      
      private var capacityComponent:IBattleSelectionCapacityComponent;
      
      private var _inputActive:Boolean = true;
      
      private var assembleUnitsNotification:AssembleUnitsNotification;
      
      public function GalaxyBattleUnitSelectionPanel(param1:DisplayObject)
      {
         super(param1);
         this.initializePanelEnv();
      }
      
      private function initializePanelEnv() : void
      {
         this.unitSelectionList = new GalaxyBattleUnitSelectionWOListComponent(this.battleUnitSelectionPanel.unitSelectionList);
         this.initUnitCapacity();
         this.initButtonList();
         this.assembleUnitsNotification = new AssembleUnitsNotification();
         index = PANEL_INDEX_BATTLE;
         this.changeCategory(Constants_Basic.UNIT_CATEGORY_UNIT);
      }
      
      private function initButtonList() : void
      {
         zSortButtonList = new Vector.<SortButtonVO>();
         zSortButtonList.push(new SortButtonVO(Constants_Basic.UNIT_CATEGORY_UNIT,this.battleUnitSelectionPanel.btn_units));
         zSortButtonList.push(new SortButtonVO(Constants_Basic.UNIT_CATEGORY_RANGED_WEAPON,this.battleUnitSelectionPanel.btn_rangedweapon));
      }
      
      override protected function init() : void
      {
         super.init();
         this.battleUnitSelectionPanel.btn_units.toolTipText = Constants_XML_Ids.ATTACK_TT_TAB_UNITS;
         this.battleUnitSelectionPanel.btn_rangedweapon.toolTipText = Constants_XML_Ids.TERMS_COMING_SOON;
      }
      
      override public function addEventsOnShow() : void
      {
         GalaxyModel.battleData.changeSelectedSignal.add(this.onChangeSelected);
         GalaxyModel.battleData.battleStartSignal.add(this.onBattleStart);
         GalaxyModel.battleData.battleCancelSignal.add(this.disableInput);
         GalaxyModel.globalInventory.slotListChanged.add(this.onChangePlayerInventory);
         GalaxyModel.battleData.changeSelectedSignal.addOnce(this.onUnitsSelected);
         super.addEventsOnShow();
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.battleData.changeSelectedSignal.remove(this.onChangeSelected);
         GalaxyModel.battleData.battleCancelSignal.remove(this.disableInput);
         GalaxyModel.battleData.battleStartSignal.remove(this.onBattleStart);
         GalaxyModel.globalInventory.slotListChanged.remove(this.onChangePlayerInventory);
         GalaxyModel.battleData.changeSelectedSignal.remove(this.onUnitsSelected);
         super.removeEventsOnHide();
      }
      
      private function initUnitCapacity() : void
      {
         if(this.capacityComponent)
         {
            this.capacityComponent.destroy();
         }
         this.battleUnitSelectionPanel.slotComponent.visible = false;
         this.capacityComponent = new GalaxyBattleUnitSelectionCapacityComponent(this.battleUnitSelectionPanel.capacityComponent);
         this.capacityComponent.show();
      }
      
      private function initDistanceWeaponCapacity() : void
      {
         if(this.capacityComponent)
         {
            this.capacityComponent.destroy();
         }
         this.battleUnitSelectionPanel.capacityComponent.visible = false;
         this.capacityComponent = new GalaxyBattleDistanceWeaponSelectionSlotComponent(this.battleUnitSelectionPanel.slotComponent);
         this.capacityComponent.show();
      }
      
      private function initButtons() : void
      {
         this.battleUnitSelectionPanel.btn_units.enableButton = this.currentCategory != Constants_Basic.UNIT_CATEGORY_UNIT;
         this.battleUnitSelectionPanel.btn_rangedweapon.enableButton = this.currentCategory != Constants_Basic.UNIT_CATEGORY_RANGED_WEAPON && !GalaxyModel.tutorialData.active;
         this.battleUnitSelectionPanel.btn_rangedweapon.enableButton = false;
      }
      
      override public function show() : void
      {
         super.show();
         lockPanel();
         this.onChangeSelected();
         this.capacityComponent.show();
         this.capacityComponent.updateCapacity();
         this.unitSelectionList.fillItemsByGroup();
         this.unitSelectionList.show();
         this.initButtons();
         this.addAssembleUnitsNotification();
         if(GalaxyModel.tutorialData.active)
         {
            GalaxyModel.tutorialData.currentStep.processUserInteraction(this.show);
         }
      }
      
      override public function hide() : void
      {
         super.hide();
         this.unitSelectionList.hide();
         this.capacityComponent.hide();
         if(this.battleUnitSelectionPanel.contains(this.assembleUnitsNotification))
         {
            this.battleUnitSelectionPanel.removeChild(this.assembleUnitsNotification);
         }
      }
      
      private function onChangePlayerInventory() : void
      {
         this.unitSelectionList.fillItemsByGroup();
      }
      
      private function addAssembleUnitsNotification() : void
      {
         textFieldManager.saveAndSetText(this.assembleUnitsNotification.txt_copy,Constants_XML_Ids.ATTACK_COPY_ALERT_UNITS_STACK);
         var _loc1_:Point = this.battleUnitSelectionPanel.globalToLocal(new Point(this.battleUnitSelectionPanel.stage.stageWidth / 2,0));
         this.assembleUnitsNotification.x = _loc1_.x - this.assembleUnitsNotification.width / 2;
         this.assembleUnitsNotification.y = -this.assembleUnitsNotification.height - this.battleUnitSelectionPanel.height - 40;
         this.assembleUnitsNotification.alpha = 0;
         this.battleUnitSelectionPanel.addChild(this.assembleUnitsNotification);
         GTweener.to(this.assembleUnitsNotification,0.3,{"alpha":1});
      }
      
      private function removeAssembleUnitsNotification() : void
      {
         GTweener.removeTweens(this.assembleUnitsNotification);
         this.battleUnitSelectionPanel.removeChild(this.assembleUnitsNotification);
      }
      
      private function changeCategory(param1:String) : Boolean
      {
         var _loc2_:Boolean = false;
         if(this.currentCategory == param1)
         {
            _loc2_ = false;
         }
         else
         {
            this.currentCategory = GalaxyModel.battleData.currentWeaponCategory = param1;
            this.initButtons();
            this.unitSelectionList.changeCategory(param1);
            zSortButtons(this.battleUnitSelectionPanel);
            setCategoryButtonToTop(param1,this.battleUnitSelectionPanel);
            _loc2_ = true;
         }
         return _loc2_;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(!isLocked && this._inputActive && !(param1.target is BasicButton && !(param1.target as BasicButton).enabled))
         {
            switch(param1.target)
            {
               case this.battleUnitSelectionPanel.btn_rangedweapon:
                  if(this.changeCategory(Constants_Basic.UNIT_CATEGORY_RANGED_WEAPON))
                  {
                     this.initDistanceWeaponCapacity();
                  }
                  break;
               case this.battleUnitSelectionPanel.btn_units:
                  if(this.changeCategory(Constants_Basic.UNIT_CATEGORY_UNIT))
                  {
                     this.initUnitCapacity();
                  }
            }
         }
      }
      
      public function onChangeSelected() : void
      {
         this.capacityComponent.updateCapacity();
         this.unitSelectionList.fillItemsByGroup();
         if(GalaxyModel.tutorialData.active)
         {
            if(GalaxyModel.battleData.unitSelectionManager.unitsSelectedSize == Constants_Tutorial.TO_SELECT_ONE_UNIT_AMOUNT)
            {
               this.onSelectOneUnitInTutorial();
            }
            else if(GalaxyModel.battleData.unitSelectionManager.unitsSelectedSize == Constants_Tutorial.TO_SELECT_REST_UNITS_AMOUNT)
            {
               this.onSelectRestUnitsInTutorial();
            }
         }
      }
      
      public function onSelectOneUnitInTutorial() : void
      {
         GalaxyModel.tutorialData.currentStep.processUserInteraction(this.onSelectOneUnitInTutorial);
      }
      
      public function onSelectRestUnitsInTutorial() : void
      {
         GalaxyModel.tutorialData.currentStep.processUserInteraction(this.onSelectRestUnitsInTutorial);
      }
      
      private function onUnitsSelected() : void
      {
         this.removeAssembleUnitsNotification();
      }
      
      private function onBattleStart() : void
      {
         this.onChangePlayerInventory();
         this.capacityComponent.updateCapacity();
         this.enableInput();
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            disp.y = disp.stage.stageHeight;
            disp.x = disp.stage.stageWidth / 2;
            if(env.hasNetworkBuddies)
            {
               disp.y -= Constants_Basic.BUDDY_PANEL_HEIGHT;
            }
         }
      }
      
      public function get battleUnitSelectionPanel() : BattleUnitSelectionPanel
      {
         return disp as BattleUnitSelectionPanel;
      }
      
      private function enableInput() : void
      {
         unLockPanel();
      }
      
      private function disableInput() : void
      {
         lockPanel();
      }
   }
}

