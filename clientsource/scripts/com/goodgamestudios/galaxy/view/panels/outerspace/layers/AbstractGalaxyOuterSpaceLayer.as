package com.goodgamestudios.galaxy.view.panels.outerspace.layers
{
   import com.goodgamestudios.galaxy.view.panels.GalaxyCategorySubLayer;
   import com.goodgamestudios.signal.StringSignal;
   import flash.display.DisplayObject;
   
   public class AbstractGalaxyOuterSpaceLayer extends GalaxyCategorySubLayer
   {
      
      public var closeSignal:StringSignal = new StringSignal();
      
      protected var layerId:String = "";
      
      public function AbstractGalaxyOuterSpaceLayer(param1:DisplayObject)
      {
         super(param1);
      }
      
      public function set slideToolTip(param1:String) : void
      {
      }
   }
}

