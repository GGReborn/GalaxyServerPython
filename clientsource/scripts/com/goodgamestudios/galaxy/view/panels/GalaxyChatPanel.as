package com.goodgamestudios.galaxy.view.panels
{
   import com.goodgamestudios.galaxy.view.helper.AllianceChatLayerHelper;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   
   public class GalaxyChatPanel extends GalaxyPanel
   {
      
      public static const NAME:String = "GalaxyChatPanel";
      
      private var allianceChat:AllianceChatLayerHelper;
      
      public function GalaxyChatPanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_CHAT;
      }
      
      override protected function init() : void
      {
         super.init();
         this.allianceChat = new AllianceChatLayerHelper(this.chatPanel.layer_chat_small);
      }
      
      override public function show() : void
      {
         super.show();
         this.allianceChat.show();
      }
      
      override public function hide() : void
      {
         this.allianceChat.hide();
         super.hide();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(isLocked)
         {
            return;
         }
         if(param1.target is BasicButton && (!(param1.target as BasicButton).enabled || (param1.target as BasicButton).isSelected))
         {
            return;
         }
         super.onClick(param1);
      }
      
      override public function updatePosition() : void
      {
         var _loc1_:Rectangle = null;
         if(Boolean(disp) && Boolean(disp.stage))
         {
            _loc1_ = disp.getBounds(null);
            disp.x = disp.stage.stageWidth;
            disp.y = 274;
         }
      }
      
      protected function get chatPanel() : ChatPanel
      {
         return disp as ChatPanel;
      }
   }
}

