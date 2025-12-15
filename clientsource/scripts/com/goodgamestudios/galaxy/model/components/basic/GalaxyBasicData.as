package com.goodgamestudios.galaxy.model.components.basic
{
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.observer.IUpdatable;
   import com.goodgamestudios.signal.GoodgameSignal;
   
   public class GalaxyBasicData implements IUpdatable
   {
      
      private var nextUpdateInterval:Number = 0;
      
      protected var _updateInterval:int = 1000;
      
      public function GalaxyBasicData()
      {
         super();
      }
      
      protected function get controller() : BasicController
      {
         return BasicController.getInstance();
      }
      
      public function get updateInterval() : int
      {
         return this._updateInterval;
      }
      
      public function set updateInterval(param1:int) : void
      {
         this._updateInterval = param1;
      }
      
      final public function update(param1:Number) : void
      {
         if(param1 > this.nextUpdateInterval)
         {
            this.nextUpdateInterval = param1 + this._updateInterval;
            this.executeUpdate(param1);
         }
      }
      
      public function executeUpdate(param1:Number) : void
      {
      }
      
      public function destroy() : void
      {
      }
      
      final public function checkSignals() : void
      {
         GoodgameSignal.checkSignals(this);
      }
   }
}

