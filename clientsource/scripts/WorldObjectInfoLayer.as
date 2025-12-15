package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1769")]
   public dynamic class WorldObjectInfoLayer extends MovieClip
   {
      
      public var assetBG:MovieClip;
      
      public var txt_copy2:TextField;
      
      public var assetHolder:emptyMC;
      
      public var levelStepper:ValueStepperComponent;
      
      public var ammoComponent:AmmoInfo;
      
      public var valueComponent:WOValueComponent;
      
      public var txt_title:TextField;
      
      public var txt_copy:TextField;
      
      public var txt_level:TextField;
      
      public function WorldObjectInfoLayer()
      {
         super();
      }
   }
}

