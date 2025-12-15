package com.goodgamestudios.galaxy.model.components
{
   import com.goodgamestudios.basic.model.components.BasicDialogHandler;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.observer.IUpdatable;
   import flash.utils.getTimer;
   
   public class GalaxyDialogHandler extends BasicDialogHandler implements IUpdatable
   {
      
      protected var _nextUpdateInterval:Number = 0;
      
      protected var _updateInterval:int;
      
      public function GalaxyDialogHandler()
      {
         super();
         this.updateInterval = 1000;
      }
      
      public static function getInstance() : GalaxyDialogHandler
      {
         if(!dialogHandler)
         {
            dialogHandler = new GalaxyDialogHandler();
         }
         return dialogHandler as GalaxyDialogHandler;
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
         showDialog(param1);
      }
      
      override protected function performDialogDisplay() : void
      {
         this._nextUpdateInterval = getTimer() + this._updateInterval;
         if(!GalaxyModel.battleData.isBattleInStation)
         {
            super.performDialogDisplay();
         }
      }
      
      public function get updateInterval() : int
      {
         return this._updateInterval;
      }
      
      public function set updateInterval(param1:int) : void
      {
         this._updateInterval = param1;
      }
   }
}

