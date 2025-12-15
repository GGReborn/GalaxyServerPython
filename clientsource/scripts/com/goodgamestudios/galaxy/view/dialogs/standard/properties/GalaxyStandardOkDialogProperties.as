package com.goodgamestudios.galaxy.view.dialogs.standard.properties
{
   import com.goodgamestudios.basic.view.dialogs.BasicStandardOkDialogProperties;
   
   public class GalaxyStandardOkDialogProperties extends BasicStandardOkDialogProperties
   {
      
      public var textParam:Array;
      
      public var btnToolTipText:String;
      
      public function GalaxyStandardOkDialogProperties(param1:String, param2:String, param3:Function = null, param4:String = "", param5:Array = null, param6:String = null)
      {
         this.textParam = param5;
         this.btnToolTipText = param6;
         super(param1,param2,param3,param4);
      }
      
      override protected function delegateText(param1:String) : String
      {
         return param1;
      }
   }
}

