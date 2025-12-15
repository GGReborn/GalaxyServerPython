package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3240")]
   public dynamic class UnitShopItem extends MovieClip
   {
      
      public var lamp:MovieClip;
      
      public var mc_contentHolder:MovieClip;
      
      public function UnitShopItem()
      {
         super();
         addFrameScript(0,this.frame1,2,this.frame3,3,this.frame4);
      }
      
      internal function frame1() : *
      {
         stop();
         this.lamp.gotoAndStop(1);
      }
      
      internal function frame3() : *
      {
         stop();
         this.lamp.gotoAndStop(2);
      }
      
      internal function frame4() : *
      {
         stop();
         this.lamp.gotoAndStop(1);
      }
   }
}

