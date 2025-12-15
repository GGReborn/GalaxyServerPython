package com.goodgamestudios.galaxy.view.panels
{
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import flash.display.DisplayObject;
   
   public class GalaxyCategorySubLayer extends GalaxyFlashUIComponent
   {
      
      protected var _params:Object;
      
      public function GalaxyCategorySubLayer(param1:DisplayObject)
      {
         super(param1);
         param1.visible = false;
      }
      
      public function setParams(param1:Object) : void
      {
         this._params = param1;
      }
      
      public function updateContent() : void
      {
      }
   }
}

