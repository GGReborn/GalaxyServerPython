package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2458")]
   public dynamic class DefenderBattleReportDialog extends MovieClip
   {
      
      public var btn_close:Btn_Close;
      
      public var btn_mail:Btn_MailSmall;
      
      public var btn_spy:Btn_Spy;
      
      public var txt_date:TextField;
      
      public var bg:MovieClip;
      
      public var defender_details_component:DefenderBattleReportDetailsComponent;
      
      public var txt_win_message:TextField;
      
      public var txt_title:TextField;
      
      public var info_second_wave:SecondAttackNotification;
      
      public var user_info:BattleReportUserInfoComponent;
      
      public function DefenderBattleReportDialog()
      {
         super();
      }
   }
}

