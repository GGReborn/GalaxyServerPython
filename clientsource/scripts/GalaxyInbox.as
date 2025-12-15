package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1419")]
   public dynamic class GalaxyInbox extends MovieClip
   {
      
      public var category_read_resourcemessage:GalaxyMessageInbox_Read_ResourceTransport;
      
      public var category_read:GalaxyMessageInbox_Read;
      
      public var btn_close:Btn_Close;
      
      public var btn_sent:Btn_Tab_164;
      
      public var category_outgoing_messages:GalaxyMessageInbox_MessageList;
      
      public var category_incoming_messages:GalaxyMessageInbox_MessageList;
      
      public var category_read_alliance_invite:GalaxyMessageInbox_Read_AllianceInvite;
      
      public var bg:emptyMC;
      
      public var txt_headline:TextField;
      
      public var category_read_alliance_application:GalaxyMessageInbox_Read_AllianceApplication;
      
      public var category_write:GalaxyMessageInbox_Write;
      
      public var btn_help:Btn_Help;
      
      public var btn_incoming:Btn_Tab_164;
      
      public function GalaxyInbox()
      {
         super();
      }
   }
}

