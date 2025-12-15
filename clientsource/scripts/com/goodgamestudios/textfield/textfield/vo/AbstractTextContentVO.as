package com.goodgamestudios.textfield.textfield.vo
{
   import org.osflash.signals.Signal;
   
   public class AbstractTextContentVO
   {
      
      public static const NAME:String = "AbstractTextContentVO";
      
      public var triggerUpdate:Boolean = true;
      
      private var _propertyChanged:Signal;
      
      public function AbstractTextContentVO()
      {
         super();
      }
      
      public function get propertyChanged() : Signal
      {
         if(!this._propertyChanged)
         {
            this._propertyChanged = new Signal();
         }
         return this._propertyChanged;
      }
      
      public function set propertyChanged(param1:Signal) : void
      {
         this._propertyChanged = param1;
      }
      
      public function dispose() : void
      {
         if(this._propertyChanged)
         {
            this._propertyChanged.removeAll();
         }
      }
      
      public function toString() : String
      {
         return NAME;
      }
   }
}

