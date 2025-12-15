package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2726")]
   public dynamic class ChatPanelLayer extends MovieClip
   {
      
      public var btn_send:Chat_Btn_Send;
      
      public var btn_swap:Btn_OpenChat;
      
      public var mc_mask:MovieClip;
      
      public var mc_textHolder:emptyMC;
      
      public var txt_title:TextField;
      
      public var txt_chatmsg:TextField;
      
      public var mc_chatslider:MovieClip;
      
      public function ChatPanelLayer()
      {
         super();
      }
   }
}

