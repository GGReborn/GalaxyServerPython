package com.goodgamestudios.galaxy.view.dialogs.properties
{
   import com.goodgamestudios.basic.view.BasicProperties;
   
   public class GalaxyBuySlotDialogProperties extends BasicProperties
   {
      
      public var amount:int;
      
      public var functionOk:Function;
      
      public var copyTextId:String;
      
      public var titleTextId:String;
      
      public var timestring:String;
      
      public var functionCloseAbort:Function;
      
      public function GalaxyBuySlotDialogProperties(param1:int, param2:Function, param3:String = "", param4:String = "", param5:String = "", param6:Function = null)
      {
         super();
         this.functionOk = param2;
         this.amount = param1;
         this.copyTextId = param4;
         this.titleTextId = param3;
         this.timestring = param5;
         this.functionCloseAbort = param6;
      }
   }
}

