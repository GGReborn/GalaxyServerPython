package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3654")]
   public dynamic class TutorialArrow extends MovieClip
   {
      
      public var mc:MovieClip;
      
      public function TutorialArrow()
      {
         super();
         addFrameScript(7,this.frame8);
      }
      
      internal function frame8() : *
      {
         this.mc.gotoAndPlay(1);
      }
   }
}

