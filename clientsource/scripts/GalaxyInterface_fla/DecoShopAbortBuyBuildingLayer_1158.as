package GalaxyInterface_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1127")]
   public dynamic class DecoShopAbortBuyBuildingLayer_1158 extends MovieClip
   {
      
      public var deco:MovieClip;
      
      public var rollOutLayer:MovieClip;
      
      public function DecoShopAbortBuyBuildingLayer_1158()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         this.deco.mouseEnabled = false;
         this.deco.mouseChildren = false;
         this.deco.enabled = false;
      }
   }
}

