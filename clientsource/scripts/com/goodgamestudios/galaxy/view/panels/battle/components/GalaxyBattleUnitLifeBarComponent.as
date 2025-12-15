package com.goodgamestudios.galaxy.view.panels.battle.components
{
   import com.goodgamestudios.basic.view.FlashUIComponent;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.HealthComponent;
   import com.goodgamestudios.graphics.utils.ColorMatrix;
   import com.goodgamestudios.signal.NoneValueSignal;
   import flash.display.DisplayObject;
   
   public class GalaxyBattleUnitLifeBarComponent extends FlashUIComponent
   {
      
      private var woVO:GalaxyWorldObjectVO;
      
      private var _isDeadSent:Boolean = false;
      
      private var unitDeadSignal:NoneValueSignal;
      
      private const GOOD_HP_COLOR:uint = 1235847;
      
      private const BAD_HP_COLOR:uint = 16502331;
      
      private const LOW_HP_COLOR:uint = 16470331;
      
      private const SELECT_COLOR:uint = 2110535;
      
      private var cm:ColorMatrix = new ColorMatrix();
      
      public function GalaxyBattleUnitLifeBarComponent(param1:DisplayObject, param2:GalaxyWorldObjectVO, param3:NoneValueSignal)
      {
         super(param1);
         this.woVO = param2;
         this.unitDeadSignal = param3;
         this.cm.reset();
         this.cm.colorize(this.GOOD_HP_COLOR,1);
         this.bar.bar_life_mc.filters = [this.cm.filter];
      }
      
      public function changeHPBar() : void
      {
         if(this._isDeadSent)
         {
            return;
         }
         var _loc1_:HealthComponent = this.woVO.getComponent(HealthComponent.TYPE) as HealthComponent;
         if(!_loc1_)
         {
            this.bar.bar_life_mc.scaleY = 0;
            return;
         }
         var _loc2_:Number = _loc1_.hitpointsInPercent;
         this.cm.reset();
         if(_loc2_ > Constants_Basic.NORMAL_HP_MIN)
         {
            this.cm.colorize(this.GOOD_HP_COLOR,1);
         }
         else if(_loc2_ > Constants_Basic.MID_HP_MIN)
         {
            this.cm.colorize(this.BAD_HP_COLOR,1);
         }
         else
         {
            this.cm.colorize(this.LOW_HP_COLOR,1);
         }
         this.bar.bar_life_mc.filters = [this.cm.filter];
         this.bar.bar_life_mc.scaleY = _loc2_;
         if(_loc1_.isDeadByHitPoints)
         {
            this.unitDeadSignal.signal();
            this._isDeadSent = true;
         }
      }
      
      public function get unitObjectId() : int
      {
         return this.woVO.objectID;
      }
      
      public function dispose() : void
      {
         this.bar.bar_life_mc.scaleY = 0;
         this.unitDeadSignal = null;
      }
      
      public function get bar() : BattleUnitLifeBarComponent
      {
         return disp as BattleUnitLifeBarComponent;
      }
   }
}

