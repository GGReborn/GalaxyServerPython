package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2901")]
   public dynamic class OuterSpaceMenuPanel extends MovieClip
   {
      
      public var layer_stationselect:OuterSpaceStationSelectLayer;
      
      public var btn_stationselect:Btn_OuterSpace_StationSelect_Tab;
      
      public var layer_filter_enemy:OuterSpaceEnemyListLayer;
      
      public var layer_map:OuterSpaceGalaxyMapLayer;
      
      public var btn_galaxymap:Btn_OuterSpace_GalaxyMap_Tab;
      
      public var btn_filter:Btn_OuterSpace_Filter_Tab;
      
      public function OuterSpaceMenuPanel()
      {
         super();
      }
   }
}

