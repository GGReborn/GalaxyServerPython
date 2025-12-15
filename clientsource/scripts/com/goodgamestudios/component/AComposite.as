package com.goodgamestudios.component
{
   import com.goodgamestudios.message.IMessageManager;
   
   public class AComposite extends AComponent
   {
      
      protected var aChildren:Vector.<AComponent>;
      
      private var _observerManager:IComponentObserverManager;
      
      private var _messageManager:IMessageManager;
      
      protected const COMPONENTS:String = "COMPONENTS";
      
      public function AComposite()
      {
         super();
         type = this.COMPONENTS;
         this.aChildren = new Vector.<AComponent>();
      }
      
      override public function add(param1:AComponent) : void
      {
         this.aChildren.push(param1);
         param1.setParent(this);
      }
      
      override public function addUnique(param1:AComponent) : void
      {
         if(hasComponent(param1.type))
         {
            this.remove(this.getChildByType(param1.type));
         }
         this.add(param1);
      }
      
      override public function remove(param1:AComponent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(param1 === this)
         {
            _loc2_ = 0;
            while(_loc2_ < this.aChildren.length)
            {
               this.safeRemove(this.aChildren[_loc2_]);
               _loc2_++;
            }
            this.aChildren = new Vector.<AComponent>();
            this.removeParentRef();
         }
         else
         {
            _loc3_ = 0;
            while(_loc3_ < this.aChildren.length)
            {
               if(this.aChildren[_loc3_] == param1)
               {
                  this.safeRemove(this.aChildren[_loc3_]);
                  this.aChildren.splice(_loc3_,1);
               }
               _loc3_++;
            }
         }
      }
      
      protected function safeRemove(param1:AComponent) : void
      {
         this.observerManager.unsubscripe(param1);
         if(param1.getComposite())
         {
            param1.remove(param1);
         }
         else
         {
            param1.removeParentRef();
         }
      }
      
      override public function getComposite() : AComposite
      {
         return this;
      }
      
      override public function getChildByIndex(param1:int) : AComponent
      {
         if(param1 > 0 && param1 <= this.aChildren.length)
         {
            return this.aChildren[param1 - 1];
         }
         return null;
      }
      
      override public function getChildByType(param1:String) : AComponent
      {
         var _loc2_:AComponent = null;
         if(param1 == type)
         {
            return this;
         }
         for each(_loc2_ in this.aChildren)
         {
            if(_loc2_.type == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      override public function operation() : void
      {
         var _loc1_:AComponent = null;
         for each(_loc1_ in this.aChildren)
         {
            _loc1_.operation();
         }
      }
      
      override public function get childrenAmount() : int
      {
         return this.aChildren.length;
      }
      
      public function get observerManager() : IComponentObserverManager
      {
         return this._observerManager;
      }
      
      public function set observerManager(param1:IComponentObserverManager) : void
      {
         this._observerManager = param1;
      }
      
      public function get messageManager() : IMessageManager
      {
         return this._messageManager;
      }
      
      public function set messageManager(param1:IMessageManager) : void
      {
         this._messageManager = param1;
      }
   }
}

