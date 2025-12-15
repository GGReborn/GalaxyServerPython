package com.goodgamestudios.galaxy.world.objects.building.buildingvisualeffectsproperties
{
   public class VisualProperties implements IVisualProperties
   {
      
      private var _properties:Object;
      
      public function VisualProperties(param1:Object)
      {
         super();
         this._properties = param1;
      }
      
      public function set properties(param1:Object) : void
      {
         this._properties = param1;
      }
      
      public function get properties() : Object
      {
         return this._properties;
      }
   }
}

