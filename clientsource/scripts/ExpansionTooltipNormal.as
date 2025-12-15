package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol861")]
   public dynamic class ExpansionTooltipNormal extends MovieClip
   {
      
      public var txt_info:TextField;
      
      public var line_bottom_1:MovieClip;
      
      public var line_bottom_2:MovieClip;
      
      public function ExpansionTooltipNormal()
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

