package com.goodgamestudios.galaxy.model.components.basic
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.signal.BooleanSignal;
   
   public class GalaxyGFXData extends GalaxyBasicData
   {
      
      private var _animationActive:Boolean = true;
      
      public var gfxAnimatedStateChangeSignal:BooleanSignal = new BooleanSignal();
      
      public function GalaxyGFXData()
      {
         super();
         this._animationActive = GalaxyModel.localData.readAnimation();
      }
      
      public function get animationActive() : Boolean
      {
         return this._animationActive;
      }
      
      public function set animationActive(param1:Boolean) : void
      {
         this._animationActive = param1;
      }
      
      public function set animationActiveAndSave(param1:Boolean) : void
      {
         this._animationActive = param1;
         GalaxyModel.localData.saveAnimation(this._animationActive);
         this.gfxAnimatedStateChangeSignal.signal(this._animationActive);
      }
      
      public function set animationActiveAndSignal(param1:Boolean) : void
      {
         this._animationActive = param1;
         this.gfxAnimatedStateChangeSignal.signal(this._animationActive);
      }
   }
}

