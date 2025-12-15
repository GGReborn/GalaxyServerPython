package GalaxyInterface_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2077")]
   public dynamic class Step_Three_1226 extends MovieClip
   {
      
      public var mc:MovieClip;
      
      public function Step_Three_1226()
      {
         super();
         addFrameScript(0,this.frame1,1,this.frame2);
      }
      
      internal function frame1() : *
      {
         this.mc.gotoAndStop(1);
      }
      
      internal function frame2() : *
      {
         this.mc.play();
      }
   }
}

