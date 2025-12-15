package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1106")]
   public dynamic class EnemyStatePanel extends MovieClip
   {
      
      public var txt_fraction:TextField;
      
      public var txt_username:TextField;
      
      public var fightIcon:MovieClip;
      
      public var icon_fraction_type:Icon_Faction_Type;
      
      public var hitAreaEnemy:MovieClip;
      
      public var txt_level:TextField;
      
      public var battleTimer:MovieClip;
      
      public var spyIcon:MovieClip;
      
      public function EnemyStatePanel()
      {
         super();
      }
   }
}

