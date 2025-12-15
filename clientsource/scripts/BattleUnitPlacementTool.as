package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3677")]
   public dynamic class BattleUnitPlacementTool extends MovieClip
   {
      
      public var txt_status:TextField;
      
      public function BattleUnitPlacementTool()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         stop();
      }
   }
}

