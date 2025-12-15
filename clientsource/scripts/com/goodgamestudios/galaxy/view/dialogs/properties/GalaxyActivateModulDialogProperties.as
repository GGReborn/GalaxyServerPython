package com.goodgamestudios.galaxy.view.dialogs.properties
{
   import com.goodgamestudios.basic.view.BasicProperties;
   
   public class GalaxyActivateModulDialogProperties extends BasicProperties
   {
      
      public var moduleWodId:int;
      
      public var elementWodId:int;
      
      public function GalaxyActivateModulDialogProperties(param1:int, param2:int)
      {
         super();
         this.moduleWodId = param1;
         this.elementWodId = param2;
      }
   }
}

