package com.goodgamestudios.galaxy.view.tutorial.properties
{
   import com.goodgamestudios.basic.view.BasicProperties;
   
   public class GalaxyTutorialStepStartPanelProperties extends BasicProperties
   {
      
      public var copy:String;
      
      public var title:String;
      
      public var closeFunction:Function;
      
      public function GalaxyTutorialStepStartPanelProperties(param1:String, param2:String, param3:Function = null)
      {
         this.copy = param1;
         this.title = param2;
         this.closeFunction = param3;
         super();
      }
   }
}

