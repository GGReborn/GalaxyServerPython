package com.goodgamestudios.galaxy.view.helper
{
   public class SortButtonVO
   {
      
      public var category:String;
      
      public var button:BasicButton;
      
      public function SortButtonVO(param1:String, param2:BasicButton)
      {
         super();
         this.category = param1;
         this.button = param2;
      }
   }
}

