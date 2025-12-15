package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3032")]
   public dynamic class StationManagmentListItem extends MovieClip
   {
      
      public var icon_type:MovieClip;
      
      public var btn_repair_all:StationManagmentListItemRepair_Btn;
      
      public var btn_shield_protection:StationManagmentListItemShield_Btn;
      
      public var txt_stationName:TextField;
      
      public var btn_change_name:StationManagmentListItemEdit_Btn;
      
      public function StationManagmentListItem()
      {
         super();
      }
   }
}

