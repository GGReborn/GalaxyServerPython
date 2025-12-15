package com.goodgamestudios.galaxy.view.dialogs.properties
{
   import com.goodgamestudios.basic.view.BasicProperties;
   import flash.display.MovieClip;
   
   public class GalaxyGlobalInventoryDeleteDialogProperties extends BasicProperties
   {
      
      public var itemName:String;
      
      public var index:int;
      
      public var itemAsset:MovieClip;
      
      public function GalaxyGlobalInventoryDeleteDialogProperties(param1:int, param2:String, param3:MovieClip)
      {
         super();
         this.itemName = param2;
         this.index = param1;
         this.itemAsset = param3;
      }
   }
}

