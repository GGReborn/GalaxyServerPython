package com.goodgamestudios.galaxy.view.panels.battle.components
{
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import com.goodgamestudios.signal.NoneValueSignal;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   
   public class GalaxyBattleUnitStatusGroupComponent
   {
      
      public static const UNITS_PER_ROW:int = 30;
      
      public static const UNIT_STEP_X:int = 5;
      
      public static const UNIT_STEP_Y:int = 22;
      
      public static const DEEFAULT_BG_HEIGHT:int = 43;
      
      private var _disp:DisplayObject;
      
      private var _unitName:String;
      
      private var _unitWodID:int;
      
      private var unitsInGroup:Dictionary;
      
      private var _isActive:Boolean;
      
      private var _numAliveUnitsInGroup:int;
      
      private var unitDeadSignal:NoneValueSignal = new NoneValueSignal();
      
      public function GalaxyBattleUnitStatusGroupComponent(param1:DisplayObject)
      {
         super();
         this._disp = param1;
         this.onInit();
      }
      
      public function clear() : void
      {
         var _loc1_:GalaxyBattleUnitLifeBarComponent = null;
         this._unitName = "";
         for each(_loc1_ in this.unitsInGroup)
         {
            _loc1_.dispose();
         }
         this.unitsInGroup = new Dictionary();
         this._unitWodID = -1;
         this._numAliveUnitsInGroup = 0;
         this.unitDeadSignal.remove(this.onUnitDeath);
      }
      
      public function onInit() : void
      {
         this.clear();
         this.unitDeadSignal.add(this.onUnitDeath);
      }
      
      public function addUnit(param1:GalaxyWorldObjectVO) : void
      {
         var _loc2_:GalaxyBattleUnitLifeBarComponent = new GalaxyBattleUnitLifeBarComponent(new BattleUnitLifeBarComponent(),param1,this.unitDeadSignal);
         this.unitsInGroup[param1.objectID] = _loc2_;
         ++this._numAliveUnitsInGroup;
         var _loc3_:int = Math.floor((this.numUnitsInGroup - 1) / GalaxyBattleUnitStatusGroupComponent.UNITS_PER_ROW);
         var _loc4_:int = (this.numUnitsInGroup - 1) % GalaxyBattleUnitStatusGroupComponent.UNITS_PER_ROW;
         this.unitHolder.addChild(_loc2_.disp);
         _loc2_.disp.x = _loc4_ * GalaxyBattleUnitStatusGroupComponent.UNIT_STEP_X;
         _loc2_.disp.y = _loc3_ * GalaxyBattleUnitStatusGroupComponent.UNIT_STEP_Y;
         this.groupComponent.bg.height = DEEFAULT_BG_HEIGHT + UNIT_STEP_Y * _loc3_;
         this.textFieldManager.setText(this.unitCountTextField,String(this._numAliveUnitsInGroup + "/" + this.numUnitsInGroup));
      }
      
      private function onUnitDeath() : void
      {
         if(this._numAliveUnitsInGroup > 0)
         {
            --this._numAliveUnitsInGroup;
            this.textFieldManager.setText(this.unitCountTextField,String(this._numAliveUnitsInGroup + "/" + this.numUnitsInGroup));
         }
      }
      
      public function updateSingleHPBar(param1:GalaxyWorldObjectVO) : void
      {
         var _loc2_:GalaxyBattleUnitLifeBarComponent = null;
         for each(_loc2_ in this.unitsInGroup)
         {
            if(_loc2_.unitObjectId == param1.objectID)
            {
               _loc2_.changeHPBar();
               break;
            }
         }
      }
      
      public function hasUnitTypeVO(param1:VisualVO) : Boolean
      {
         return param1.wodId == this._unitWodID;
      }
      
      public function get unitWodID() : int
      {
         return this._unitWodID;
      }
      
      public function set unitWodID(param1:int) : void
      {
         this._unitWodID = param1;
      }
      
      public function get groupComponent() : BattleUnitStatusGroupComponent
      {
         return this._disp as BattleUnitStatusGroupComponent;
      }
      
      public function get unitName() : String
      {
         return this._unitName;
      }
      
      public function set unitName(param1:String) : void
      {
         this._unitName = param1;
         this.textFieldManager.setText(this.unitNameTextField,param1);
      }
      
      public function get isActive() : Boolean
      {
         return this._isActive;
      }
      
      public function get numUnitsInGroup() : int
      {
         var _loc2_:GalaxyBattleUnitLifeBarComponent = null;
         var _loc1_:int = 0;
         for each(_loc2_ in this.unitsInGroup)
         {
            _loc1_++;
         }
         return _loc1_;
      }
      
      public function get unitHolder() : MovieClip
      {
         return this.groupComponent.holder_mc;
      }
      
      public function get unitNameTextField() : TextField
      {
         return this.groupComponent.txt_copy_unitname;
      }
      
      public function get unitCountTextField() : TextField
      {
         return this.groupComponent.txt_copy_unitcount;
      }
      
      public function get height() : int
      {
         var _loc1_:int = Math.floor((this.numUnitsInGroup - 1) / GalaxyBattleUnitStatusGroupComponent.UNITS_PER_ROW);
         return this.unitHolder.y + _loc1_ * GalaxyBattleUnitStatusGroupComponent.UNIT_STEP_Y;
      }
      
      protected function get textFieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
   }
}

