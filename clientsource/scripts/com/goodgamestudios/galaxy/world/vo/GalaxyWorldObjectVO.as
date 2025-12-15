package com.goodgamestudios.galaxy.world.vo
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.vo.component.GalaxyComposite;
   import com.goodgamestudios.isocore.vo.IsoObjectVO;
   import com.goodgamestudios.observer.IUpdatable;
   
   public class GalaxyWorldObjectVO extends IsoObjectVO implements IUpdatable
   {
      
      private var _composite:GalaxyComposite;
      
      protected var _nextUpdateInterval:Number = 0;
      
      protected var _updateInterval:int;
      
      public function GalaxyWorldObjectVO()
      {
         super();
         this._composite = new GalaxyComposite();
         this.updateInterval = 500;
      }
      
      override public function fillFromParamXML(param1:XML) : void
      {
         super.fillFromParamXML(param1);
      }
      
      override public function loadFromParamObject(param1:Object) : void
      {
         super.loadFromParamObject(param1);
         GalaxyModel.worldObjectData.worldObjectCreator.updateVO(param1,this);
      }
      
      public function get composite() : GalaxyComposite
      {
         return this._composite;
      }
      
      public function getComponent(param1:String) : AComponent
      {
         if(this.composite)
         {
            return this.composite.getChildByType(param1);
         }
         return null;
      }
      
      public function addComponent(param1:AComponent, param2:Boolean = false) : void
      {
         this._composite.add(param1);
         if(param2)
         {
            this._composite.observerManager.subscripe(param1);
         }
      }
      
      override public function destroy() : void
      {
         if(this.composite)
         {
            this.composite.remove(this.composite);
            this.composite.observerManager.unsubscripeAllObserver();
            this._composite.observerManager = null;
            this._composite.messageManager = null;
            this._composite = null;
         }
         super.destroy();
      }
      
      public function executeUpdate(param1:Number) : void
      {
         if(this.composite)
         {
            this._composite.observerManager.notify(param1);
         }
      }
      
      public function update(param1:Number) : void
      {
         if(param1 > this._nextUpdateInterval)
         {
            this._nextUpdateInterval = param1 + this._updateInterval;
            this.executeUpdate(param1);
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

