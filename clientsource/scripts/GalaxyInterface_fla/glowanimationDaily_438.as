package GalaxyInterface_fla
{
   import fl.transitions.Tween;
   import fl.transitions.easing.Regular;
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2012")]
   public dynamic class glowanimationDaily_438 extends MovieClip
   {
      
      public var Glow:MovieClip;
      
      public var nutween:Tween;
      
      public function glowanimationDaily_438()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         this.nutween = new Tween(this.Glow,"y",Regular.easeOut,2,220,1.5,true);
      }
   }
}

