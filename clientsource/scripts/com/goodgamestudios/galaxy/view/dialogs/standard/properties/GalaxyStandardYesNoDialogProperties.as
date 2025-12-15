package com.goodgamestudios.galaxy.view.dialogs.standard.properties
{
   import com.goodgamestudios.basic.view.dialogs.BasicStandardYesNoDialogProperties;
   
   public class GalaxyStandardYesNoDialogProperties extends BasicStandardYesNoDialogProperties
   {
      
      public function GalaxyStandardYesNoDialogProperties(param1:String, param2:String, param3:Function = null, param4:Function = null, param5:Function = null, param6:String = "", param7:String = "")
      {
         super(param1,param2,param3,param4,param5,param6,param7);
      }
      
      override protected function delegateText(param1:String) : String
      {
         return param1;
      }
   }
}

