package com.goodgamestudios.galaxy.view.dialogs.properties
{
   import com.goodgamestudios.basic.view.BasicProperties;
   import com.goodgamestudios.galaxy.world.vo.component.ResourceGainComponent;
   
   public class GalaxyNotEnoughStorageCapasityDialogProperties extends BasicProperties
   {
      
      public var resourceGainComponent:ResourceGainComponent;
      
      public var functionYes:Function;
      
      public function GalaxyNotEnoughStorageCapasityDialogProperties(param1:ResourceGainComponent, param2:Function)
      {
         super();
         this.resourceGainComponent = param1;
         this.functionYes = param2;
      }
   }
}

