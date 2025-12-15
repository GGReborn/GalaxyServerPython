package com.goodgamestudios.basic.model.components
{
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.observer.IUpdatable;
   import flash.events.EventDispatcher;
   
   public class BasicData extends EventDispatcher implements IUpdatable
   {
      
      protected var _updateData:Boolean = true;
      
      protected var _nextUpdateInterval:Number = 0;
      
      protected var _updateInterval:int = 1000;
      
      public function BasicData()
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
      
      public function get updateData() : Boolean
      {
         return this._updateData;
      }
      
      public function set updateData(param1:Boolean) : void
      {
         this._updateData = param1;
      }
      
      public function update(param1:Number) : void
      {
         if(param1 > this._nextUpdateInterval)
         {
            this._nextUpdateInterval = param1 + this._updateInterval;
            this.executeUpdate(param1);
         }
      }
      
      public function executeUpdate(param1:Number) : void
      {
      }
      
      public function destroy() : void
      {
      }
   }
}

