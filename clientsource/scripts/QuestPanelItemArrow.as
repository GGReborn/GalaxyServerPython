package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2800")]
   public dynamic class QuestPanelItemArrow extends MovieClip
   {
      
      public var end_part:MovieClip;
      
      public var txt_status:TextField;
      
      public var bg_holder:emptyMC;
      
      public function QuestPanelItemArrow()
      {
         super();
         addFrameScript(0,this.frame1,114,this.frame115);
      }
      
      internal function frame1() : *
      {
         mouseEnabled = false;
         mouseChildren = false;
      }
      
      internal function frame115() : *
      {
         gotoAndPlay(20);
      }
   }
}

