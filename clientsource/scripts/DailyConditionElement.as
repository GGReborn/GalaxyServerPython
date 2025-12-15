package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3999")]
   public dynamic class DailyConditionElement extends MovieClip
   {
      
      public var txt_title:TextField;
      
      public var txt_todo:TextField;
      
      public function DailyConditionElement()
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

