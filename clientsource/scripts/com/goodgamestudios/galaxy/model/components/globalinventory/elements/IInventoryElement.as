package com.goodgamestudios.galaxy.model.components.globalinventory.elements
{
   import com.goodgamestudios.galaxy.view.scrollList.IItemRender;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import flash.display.DisplayObject;
   
   public interface IInventoryElement
   {
      
      function get element() : GalaxyWorldObjectVO;
      
      function get amount() : int;
      
      function set amount(param1:int) : void;
      
      function get index() : int;
      
      function get locked() : Boolean;
      
      function get firstLockedElement() : Boolean;
      
      function get itemRender() : IItemRender;
      
      function createDisp() : DisplayObject;
      
      function createElement(param1:int) : void;
      
      function destroy() : void;
      
      function set index(param1:int) : void;
      
      function set locked(param1:Boolean) : void;
      
      function set firstLockedElement(param1:Boolean) : void;
      
      function set element(param1:GalaxyWorldObjectVO) : void;
   }
}

