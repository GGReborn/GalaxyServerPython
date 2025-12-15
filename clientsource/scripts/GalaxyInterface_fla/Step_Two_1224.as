package GalaxyInterface_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2067")]
   public dynamic class Step_Two_1224 extends MovieClip
   {
      
      public var mc:MovieClip;
      
      public function Step_Two_1224()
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

