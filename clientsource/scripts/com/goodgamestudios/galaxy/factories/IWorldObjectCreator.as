package com.goodgamestudios.galaxy.factories
{
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.isocore.vo.VisualVO;
   
   public interface IWorldObjectCreator
   {
      
      function create(param1:WodElementVO) : VisualVO;
      
      function updateVO(param1:Object, param2:VisualVO) : void;
      
      function disposeList(param1:Vector.<GalaxyWorldObjectVO>) : Vector.<GalaxyWorldObjectVO>;
   }
}

