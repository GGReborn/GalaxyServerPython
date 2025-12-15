package com.goodgamestudios.galaxy.view.components
{
   public interface IGalaxyViewComponent
   {
      
      function removeEventsOnDestroy() : void;
      
      function removeEventsOnHide() : void;
      
      function addEventsOnShow() : void;
      
      function addEventsOnInit() : void;
   }
}

