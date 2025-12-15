package com.goodgamestudios.isocore.objects.backgrond
{
   import com.goodgamestudios.isocore.VisualElement;
   import flash.utils.getDefinitionByName;
   
   public class BasicBackground extends VisualElement
   {
      
      private var _isClickable:Boolean;
      
      public function BasicBackground()
      {
         super();
      }
      
      public function set isClickable(param1:Boolean) : void
      {
         this._isClickable = param1;
      }
      
      public function get isClickable() : Boolean
      {
         return this._isClickable;
      }
      
      override protected function initVisualRep() : void
      {
         var _loc1_:Class = null;
         if(disp == null)
         {
            _loc1_ = getDefinitionByName(visClassName) as Class;
            disp = new _loc1_();
         }
      }
   }
}

