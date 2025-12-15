package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.component.AComposite;
   import com.goodgamestudios.galaxy.world.vo.component.manager.GalaxyComponentMessageManager;
   import com.goodgamestudios.galaxy.world.vo.component.manager.GalaxyComponentObserverManager;
   
   public class GalaxyComposite extends AComposite
   {
      
      public function GalaxyComposite()
      {
         super();
         observerManager = new GalaxyComponentObserverManager();
         messageManager = new GalaxyComponentMessageManager();
      }
      
      public function get children() : Vector.<AComponent>
      {
         return aChildren;
      }
   }
}

