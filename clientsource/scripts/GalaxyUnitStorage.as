package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3064")]
   public dynamic class GalaxyUnitStorage extends MovieClip
   {
      
      public var btn_close:Btn_Close;
      
      public var icon_units:MovieClip;
      
      public var unitStorageList:GalaxyUnitStorageList;
      
      public var mc_statusbar:UnitStorageStatusBarContainer;
      
      public var btn_unit_transfer:Btn_TextLeftGrowBlue;
      
      public var bg:emptyMC;
      
      public var icon_unit_transfer:MovieClip;
      
      public var txt_capacity:TextField;
      
      public var txt_title:TextField;
      
      public var btn_help:Btn_Help;
      
      public function GalaxyUnitStorage()
      {
         super();
      }
   }
}

