package com.goodgamestudios.galaxy.view.dialogs.ingameevents.goroxexpansion
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.enums.FactionType;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.ingameevents.GalaxyIngameEventDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyEventGoroxExpansionDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyEventGoroxExpansionDialog";
      
      private const NPC_OFFSET_Y:int = 150;
      
      public function GalaxyEventGoroxExpansionDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function applyProperties() : void
      {
         textFieldManager.saveAndSetText(this.eventDialog.txt_title,Constants_XML_Ids.GOROXEXPANSION_TITLE_GOROXEXPANSION);
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.eventDialog.btn_show.txt_label,Constants_XML_Ids.GOROXEXPANSION_BTN_SHOWBASE);
         this.updateStatus();
         this.initFaction(GalaxyModel.ownerData.getOwnInfoVO().factionId);
      }
      
      override protected function init() : void
      {
         super.init();
         WodPicHelper.addWodPicWithClassName("Npc_3",this.eventDialog.npcHolder,0,0,0.5);
         this.eventDialog.npcHolder.y += this.NPC_OFFSET_Y;
      }
      
      private function updateStatus() : void
      {
         if(this.eventProperties.eventProxy.isDone())
         {
            this.eventDialog.mc_status.gotoAndStop(2);
         }
         else
         {
            this.eventDialog.mc_status.gotoAndStop(1);
         }
         if(this.eventProperties.eventProxy.isDone())
         {
            this.eventDialog.btn_show.visible = false;
         }
         else
         {
            this.eventDialog.btn_show.visible = true;
         }
         if(this.eventProperties.eventProxy.isDone())
         {
            this.eventDialog.reward_check_1.visible = true;
         }
         else
         {
            this.eventDialog.reward_check_1.visible = false;
         }
         if(this.eventProperties.eventProxy.isDone())
         {
            this.eventDialog.reward_check_2.visible = true;
         }
         else
         {
            this.eventDialog.reward_check_2.visible = false;
         }
      }
      
      private function initFaction(param1:int) : void
      {
         var _loc2_:String = null;
         var _loc3_:String = null;
         switch(param1)
         {
            case FactionType.Servana.index:
               if(this.eventProperties.eventProxy.isDone())
               {
                  _loc2_ = Constants_XML_Ids.GOROXEXPANSION_COPY_DESCRIPTION_FINISHED_2;
               }
               else
               {
                  _loc2_ = Constants_XML_Ids.GOROXEXPANSION_COPY_DESCRIPTION_2;
               }
               this.eventDialog.mc_faction.gotoAndStop(1);
               break;
            case FactionType.LuckyStarSystem.index:
               if(this.eventProperties.eventProxy.isDone())
               {
                  _loc2_ = Constants_XML_Ids.GOROXEXPANSION_COPY_DESCRIPTION_FINISHED_3;
               }
               else
               {
                  _loc2_ = Constants_XML_Ids.GOROXEXPANSION_COPY_DESCRIPTION_3;
               }
               this.eventDialog.mc_faction.gotoAndStop(2);
               break;
            case FactionType.Protosyn.index:
               if(this.eventProperties.eventProxy.isDone())
               {
                  _loc2_ = Constants_XML_Ids.GOROXEXPANSION_COPY_DESCRIPTION_FINISHED_4;
               }
               else
               {
                  _loc2_ = Constants_XML_Ids.GOROXEXPANSION_COPY_DESCRIPTION_4;
               }
               this.eventDialog.mc_faction.gotoAndStop(3);
         }
         if(this.eventProperties.eventProxy.isDone())
         {
            _loc3_ = "";
         }
         else
         {
            _loc3_ = Constants_XML_Ids.GOROXEXPANSION_COPY_TIP;
         }
         textFieldManager.saveAndSetText(this.eventDialog.txt_copy1,_loc3_);
         textFieldManager.saveAndSetText(this.eventDialog.txt_copy2,Constants_XML_Ids.TERMS_REWARD);
         textFieldManager.saveAndSetText(this.eventDialog.txt_copy,_loc2_);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.eventDialog.btn_close:
               hide();
               break;
            case this.eventDialog.btn_show:
               layoutManager.toogleIsoAndOuterSpace();
         }
      }
      
      protected function get eventProperties() : GalaxyIngameEventDialogProperties
      {
         return properties as GalaxyIngameEventDialogProperties;
      }
      
      protected function get eventDialog() : EventGoroxExpansion
      {
         return disp as EventGoroxExpansion;
      }
   }
}

