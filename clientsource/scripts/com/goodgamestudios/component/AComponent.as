package com.goodgamestudios.component
{
   import flash.errors.IllegalOperationError;
   
   public class AComponent
   {
      
      protected var parentNode:AComposite = null;
      
      private var _type:String;
      
      public function AComponent()
      {
         super();
      }
      
      public function toString() : String
      {
         return "";
      }
      
      public function add(param1:AComponent) : void
      {
         throw new IllegalOperationError("add operation not supported");
      }
      
      public function addUnique(param1:AComponent) : void
      {
         throw new IllegalOperationError("add operation not supported");
      }
      
      public function remove(param1:AComponent) : void
      {
         throw new IllegalOperationError("remove operation not supported");
      }
      
      internal function setParent(param1:AComposite) : void
      {
         this.parentNode = param1;
         this.subscripeToMessageManager();
         this.onInit();
      }
      
      protected function onInit() : void
      {
      }
      
      public function getParent() : AComposite
      {
         return this.parentNode;
      }
      
      public function getRoot() : AComposite
      {
         var _loc2_:AComposite = null;
         var _loc1_:AComposite = this.getParent();
         if(!_loc1_)
         {
            return null;
         }
         do
         {
            _loc2_ = _loc1_;
            _loc1_ = _loc2_.getParent();
         }
         while(_loc1_ != null);
         
         return _loc2_;
      }
      
      public function getComposite() : AComposite
      {
         return null;
      }
      
      public function removeParentRef() : void
      {
         this.unsubscripeFromMessageManager();
         this.onRemove();
      }
      
      protected function onRemove() : void
      {
      }
      
      public function getChildByIndex(param1:int) : AComponent
      {
         throw new IllegalOperationError("getChild operation not supported");
      }
      
      public function getChildByType(param1:String) : AComponent
      {
         return this;
      }
      
      public function getChildByClass(param1:AComponent) : AComponent
      {
         return this;
      }
      
      public function hasComponent(param1:String) : Boolean
      {
         return this.getChildByType(param1) != null;
      }
      
      public function get childrenAmount() : int
      {
         return 1;
      }
      
      public function operation() : void
      {
      }
      
      public function update(param1:int) : void
      {
      }
      
      public function subscripeToMessageManager() : void
      {
      }
      
      public function unsubscripeFromMessageManager() : void
      {
      }
      
      public function destroy() : void
      {
      }
      
      public function get type() : String
      {
         return this._type;
      }
      
      public function set type(param1:String) : void
      {
         this._type = param1;
      }
   }
}

