package com.goodgamestudios.galaxy.model.components.configurablefeature.components
{
   public interface IConfigurableFeature
   {
      
      function destroy() : void;
      
      function parseStartupData(param1:Object) : void;
      
      function parseShowData(param1:Object) : void;
      
      function get vo() : AConfigurableFeatureVO;
      
      function set vo(param1:AConfigurableFeatureVO) : void;
      
      function update(param1:Number) : void;
      
      function hide() : void;
      
      function get id() : int;
      
      function set id(param1:int) : void;
   }
}

