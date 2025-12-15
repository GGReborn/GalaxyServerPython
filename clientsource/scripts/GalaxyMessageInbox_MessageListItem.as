package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1361")]
   public dynamic class GalaxyMessageInbox_MessageListItem extends MovieClip
   {
      
      public var txt_date:TextField;
      
      public var txt_subject:TextField;
      
      public var unreadLayer:MovieClip;
      
      public var txt_sender:TextField;
      
      public var btn_mark:MessagePanelCheckbox;
      
      public function GalaxyMessageInbox_MessageListItem()
      {
         super();
      }
   }
}

