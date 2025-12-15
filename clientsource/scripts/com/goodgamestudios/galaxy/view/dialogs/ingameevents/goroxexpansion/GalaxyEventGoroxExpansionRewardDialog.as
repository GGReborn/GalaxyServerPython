package com.goodgamestudios.galaxy.view.dialogs.ingameevents.goroxexpansion
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyEventGoroxExpansionRewardDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyEventGoroxExpansionRewardDialog";
      
      private const NPC_OFFSET_Y:int = 155;
      
      public function GalaxyEventGoroxExpansionRewardDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function applyProperties() : void
      {
         textFieldManager.saveAndSetText(this.eventDialog.mc_title.txt_title,Constants_XML_Ids.GOROXEXPANSION_TITLE_GOROXEXPANSION_REWARD);
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            super.updatePosition();
            disp.y = disp.stage.stageHeight / 2;
            disp.x = disp.stage.stageWidth / 2;
         }
      }
      
      override public function show() : void
      {
         super.show();
         this.eventDialog.gotoAndPlay(1);
         textFieldManager.saveAndSetText(this.eventDialog.btn_ok.txt_label,Constants_XML_Ids.GOROXEXPANSION_BTN_REWARD_CONFIRM);
      }
      
      override protected function init() : void
      {
         super.init();
         WodPicHelper.addWodPicWithClassName("Npc_3",this.eventDialog.mc_npc.npcHolder,0,0,0.5);
         this.eventDialog.mc_npc.npcHolder.y += this.NPC_OFFSET_Y;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.eventDialog.btn_ok:
               hide();
         }
      }
      
      protected function get eventDialog() : EventGoroxExpansionReward
      {
         return disp as EventGoroxExpansionReward;
      }
   }
}

