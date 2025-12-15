package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3270")]
   public dynamic class AllianceExternalInfoPanel extends MovieClip
   {
      
      public var btn_close:Btn_Close;
      
      public var icon_alliance_leader:MovieClip;
      
      public var icon_fraction:Icon_Faction_Type;
      
      public var overviewComponent:AllianceExternalOverviewComponent;
      
      public var bg:emptyMC;
      
      public var memberlistComponent:AllianceExternalMemberlistComponent;
      
      public var txt_title:TextField;
      
      public var btn_help:Btn_Help;
      
      public var btn_apply_for_membership:Btn_Mail;
      
      public function AllianceExternalInfoPanel()
      {
         super();
      }
   }
}

