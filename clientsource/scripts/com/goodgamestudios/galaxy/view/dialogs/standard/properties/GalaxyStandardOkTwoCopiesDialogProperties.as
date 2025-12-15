package com.goodgamestudios.galaxy.view.dialogs.standard.properties
{
   import com.goodgamestudios.basic.view.dialogs.BasicStandardOkDialogProperties;
   
   public class GalaxyStandardOkTwoCopiesDialogProperties extends BasicStandardOkDialogProperties
   {
      
      public var copy2:String;
      
      public var btnToolTipText:String;
      
      public var textParam:Array;
      
      public var textParam2:Array;
      
      public function GalaxyStandardOkTwoCopiesDialogProperties(param1:String, param2:String, param3:String, param4:Function = null, param5:String = "", param6:Array = null, param7:Array = null, param8:String = null)
      {
         this.textParam = param6;
         this.textParam2 = param7;
         this.copy2 = param3;
         this.btnToolTipText = param8;
         super(param1,param2,param4,param5);
      }
      
      override protected function delegateText(param1:String) : String
      {
         return param1;
      }
   }
}

