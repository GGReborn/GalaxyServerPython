package com.goodgamestudios.isocore
{
   import com.goodgamestudios.input.Input;
   import com.goodgamestudios.isocore.map.IsoMap;
   import com.goodgamestudios.isocore.objects.IsoObject;
   import com.goodgamestudios.isocore.vo.LevelVO;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import com.goodgamestudios.isocore.vo.WorldVO;
   import flash.display.Sprite;
   import flash.events.IEventDispatcher;
   
   public interface IIsoWorld extends IEventDispatcher
   {
      
      function get map() : IsoMap;
      
      function set map(param1:IsoMap) : void;
      
      function get objectCollection() : IsoWorldObjectCollection;
      
      function get layerCollection() : IsoWorldLayerCollection;
      
      function get isRunning() : Boolean;
      
      function get lastUpdateTimestamp() : Number;
      
      function addLevelElement(param1:VisualVO) : VisualElement;
      
      function removeVisualElement(param1:VisualElement) : void;
      
      function addDragIsoObject(param1:VisualVO) : void;
      
      function get mouse() : IsoMouse;
      
      function get voClassPath() : String;
      
      function get objectClassPath() : String;
      
      function set mouse(param1:IsoMouse) : void;
      
      function get camera() : IsoCamera;
      
      function set camera(param1:IsoCamera) : void;
      
      function get input() : Input;
      
      function get levelData() : LevelVO;
      
      function set levelData(param1:LevelVO) : void;
      
      function levelDataUpdate() : void;
      
      function buildWorldFromLevelVO(param1:WorldVO) : Boolean;
      
      function doAction(param1:int, param2:Array = null) : void;
      
      function destroyWorld() : void;
      
      function get worldLayer() : Sprite;
      
      function bringObjectToFront(param1:IsoObject, param2:Array) : void;
   }
}

