package com.goodgamestudios.galaxy.view.panels.battle
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import com.goodgamestudios.galaxy.view.panels.battle.components.GalaxyBattleUnitStatusGroupComponent;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import com.goodgamestudios.utils.DictionaryUtil;
   import flash.display.DisplayObject;
   import flash.utils.Dictionary;
   
   public class GalaxyBattleUnitLifeStatusPanel extends GalaxyPanel
   {
      
      public static const NAME:String = "GalaxyBattleUnitLifeStatusPanel";
      
      private var battleGroups:Dictionary = new Dictionary();
      
      public function GalaxyBattleUnitLifeStatusPanel(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         textFieldManager.saveAndSetText(this.panel.txt_title_unit_status,Constants_XML_Ids.ATTACK_TT_TAB_UNITS);
      }
      
      override public function addEventsOnInit() : void
      {
         super.addEventsOnInit();
         GalaxyModel.battleData.changeNewUnitsSignal.add(this.onChangeUnits);
         GalaxyModel.battleData.battleStartSignal.add(this.onBattleStart);
         GalaxyModel.battleData.battleEndSignal.add(this.onBattleEnd);
         GalaxyModel.battleData.changeUnitsHPSignal.add(this.updateSingleHPBar);
      }
      
      override public function removeEventsOnDestroy() : void
      {
         super.removeEventsOnDestroy();
         GalaxyModel.battleData.changeNewUnitsSignal.remove(this.onChangeUnits);
         GalaxyModel.battleData.battleStartSignal.remove(this.onBattleStart);
         GalaxyModel.battleData.battleEndSignal.remove(this.onBattleEnd);
         GalaxyModel.battleData.changeUnitsHPSignal.remove(this.updateSingleHPBar);
      }
      
      private function onChangeUnits(param1:GalaxyWorldObjectVO) : void
      {
         var _loc2_:GalaxyBattleUnitStatusGroupComponent = this.findUnitGroupByVO(param1);
         _loc2_.addUnit(param1);
         this.computeGroupPositions();
      }
      
      private function onBattleStart() : void
      {
         this.initBattlegroups();
      }
      
      private function onBattleEnd() : void
      {
         this.initBattlegroups();
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            disp.x = 0;
         }
      }
      
      private function initBattlegroups() : void
      {
         var _loc1_:GalaxyBattleUnitStatusGroupComponent = null;
         for each(_loc1_ in this.battleGroups)
         {
            this.panel.holder_mc.removeChild(_loc1_.groupComponent);
            _loc1_.clear();
         }
         this.battleGroups = new Dictionary();
      }
      
      protected function findUnitGroupByVO(param1:VisualVO) : GalaxyBattleUnitStatusGroupComponent
      {
         if(this.battleGroups[param1.wodId])
         {
            return this.battleGroups[param1.wodId];
         }
         var _loc2_:GalaxyBattleUnitStatusGroupComponent = new GalaxyBattleUnitStatusGroupComponent(new BattleUnitStatusGroupComponent());
         this.battleGroups[param1.wodId] = _loc2_;
         var _loc3_:BaseDefinitionComponent = GalaxyWorldObjectVO(param1).getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         _loc2_.unitName = GalaxyModel.languageData.getTextById(_loc3_.baseID + Constants_XML_Ids.UNIT_NAME);
         _loc2_.unitWodID = param1.wodId;
         this.panel.holder_mc.addChild(_loc2_.groupComponent);
         this.computeGroupPositions();
         return _loc2_;
      }
      
      private function updateSingleHPBar(param1:GalaxyWorldObjectVO) : void
      {
         var _loc2_:GalaxyBattleUnitStatusGroupComponent = null;
         for each(_loc2_ in this.battleGroups)
         {
            if(_loc2_.unitWodID == param1.wodId)
            {
               _loc2_.updateSingleHPBar(param1);
               break;
            }
         }
      }
      
      private function computeGroupPositions() : void
      {
         var _loc3_:DisplayObject = null;
         var _loc4_:DisplayObject = null;
         if(this.battleGroups.length <= 1)
         {
            return;
         }
         var _loc1_:Array = DictionaryUtil.getKeys(this.battleGroups);
         var _loc2_:int = 1;
         while(_loc2_ < _loc1_.length)
         {
            _loc3_ = GalaxyBattleUnitStatusGroupComponent(this.battleGroups[_loc1_[_loc2_ - 1]]).groupComponent;
            _loc4_ = GalaxyBattleUnitStatusGroupComponent(this.battleGroups[_loc1_[_loc2_]]).groupComponent;
            _loc4_.y = _loc3_.y + _loc3_.height + 3;
            _loc2_++;
         }
         this.updatePosition();
      }
      
      public function get panel() : BattleUnitLifeStatusPanel
      {
         return disp as BattleUnitLifeStatusPanel;
      }
   }
}

