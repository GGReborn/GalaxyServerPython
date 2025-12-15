package com.goodgamestudios.rendering
{
   public class BasicItemJsonData
   {
      
      private var itemXML:XML;
      
      public function BasicItemJsonData()
      {
         super();
      }
      
      public function parseNetworkXML(param1:XML) : void
      {
         this.itemXML = param1;
      }
      
      public function getJsonById(param1:String) : String
      {
         var _loc2_:XMLList = this.itemXML[param1];
         return _loc2_.toString();
      }
   }
}

