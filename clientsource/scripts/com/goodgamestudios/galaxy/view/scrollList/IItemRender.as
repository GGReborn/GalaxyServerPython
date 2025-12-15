package com.goodgamestudios.galaxy.view.scrollList
{
   import com.goodgamestudios.galaxy.model.components.globalinventory.elements.ContentVO;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   
   public interface IItemRender
   {
      
      function addDisp(param1:DisplayObject, param2:DisplayObjectContainer) : void;
      
      function set content(param1:ContentVO) : void;
      
      function set x(param1:Number) : void;
      
      function set y(param1:Number) : void;
      
      function get x() : Number;
      
      function get y() : Number;
      
      function get width() : Number;
      
      function get height() : Number;
      
      function destroy() : void;
   }
}

