package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1363")]
   public dynamic class GalaxyMessageInbox_MessageList extends MovieClip
   {
      
      public var txt_title_sender:TextField;
      
      public var txt_title_date:TextField;
      
      public var btn_write:Btn_WriteMessage_Big;
      
      public var btn_markall:Checkbox_Small;
      
      public var txt_title_subject:TextField;
      
      public var btn_delete:Btn_Delete;
      
      public var mc_itemContainer:MovieClip;
      
      public var listselection:GalaxyComboboxBlue;
      
      public function GalaxyMessageInbox_MessageList()
      {
         super();
      }
   }
}

