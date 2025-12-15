package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1508")]
   public dynamic class DailyQuestLayer extends MovieClip
   {
      
      public var condition_component:DailyConditionComponent;
      
      public var reward_component:DailyRewardComponent;
      
      public var txt_counter:TextField;
      
      public var txt_description:TextField;
      
      public function DailyQuestLayer()
      {
         super();
      }
   }
}

