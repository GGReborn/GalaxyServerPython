package com.goodgamestudios.galaxy.view.dialogs.ingameevents
{
   import com.goodgamestudios.basic.view.BasicProperties;
   import com.goodgamestudios.galaxy.model.components.ingameevents.interfaces.IBaseIngameEventProxy;
   
   public class GalaxyIngameEventDialogProperties extends BasicProperties
   {
      
      public var eventProxy:IBaseIngameEventProxy;
      
      public function GalaxyIngameEventDialogProperties(param1:IBaseIngameEventProxy)
      {
         super();
         this.eventProxy = param1;
      }
   }
}

