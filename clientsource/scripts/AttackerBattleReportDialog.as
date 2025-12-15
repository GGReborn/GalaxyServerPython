package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1573")]
   public dynamic class AttackerBattleReportDialog extends MovieClip
   {
      
      public var btn_close:Btn_Close;
      
      public var attacker_details_component:AttackerBattleReportDetailsComponent;
      
      public var btn_mail:Btn_MailSmall;
      
      public var btn_spy:Btn_Spy;
      
      public var txt_date:TextField;
      
      public var bg:MovieClip;
      
      public var txt_win_message:TextField;
      
      public var txt_title:TextField;
      
      public var info_second_wave:SecondAttackCountdown;
      
      public var user_info:BattleReportUserInfoComponent;
      
      public function AttackerBattleReportDialog()
      {
         super();
      }
   }
}

