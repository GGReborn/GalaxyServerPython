package com.goodgamestudios.galaxy.view.dialogs.quest
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.quest.starter.StarterItemVO;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import flash.geom.Point;
   
   public class GalaxyQuestNewDialogEntry
   {
      
      private const ORIENT_LEFT:int = 1;
      
      private const ORIENT_RIGHT:int = 2;
      
      private const TF_POSI_LEFT:Point = new Point(190,10);
      
      private const TF_POSI_RIGHT:Point = new Point(17,10);
      
      private const CHAR_POSI_LEFT:Point = new Point(75,135);
      
      private const CHAR_POSI_RIGHT:Point = new Point(358,135);
      
      private const CHAR_SCALE:Number = 1;
      
      private var _item:QuestNewDialogEntry;
      
      private var _orientRight:Boolean;
      
      private var _starterItemVO:StarterItemVO;
      
      public function GalaxyQuestNewDialogEntry(param1:QuestNewDialogEntry, param2:StarterItemVO, param3:Boolean = false)
      {
         super();
         this._item = param1;
         this._starterItemVO = param2;
         this._orientRight = param3;
         this._item.mouseChildren = this._item.mouseEnabled = this._item.cacheAsBitmap = false;
         this.initOrientation();
         this.setValues();
      }
      
      private function initOrientation() : void
      {
         if(!this._orientRight)
         {
            this._item.gotoAndStop(this.ORIENT_LEFT);
            this._item.txt_copy_dialog.x = this.TF_POSI_LEFT.x;
            this._item.txt_copy_dialog.y = this.TF_POSI_LEFT.y;
         }
         else
         {
            this._item.gotoAndStop(this.ORIENT_RIGHT);
            this._item.txt_copy_dialog.x = this.TF_POSI_RIGHT.x;
            this._item.txt_copy_dialog.y = this.TF_POSI_RIGHT.y;
         }
      }
      
      private function setValues() : void
      {
         var _loc1_:GoodgameMovieClip = this._item.icon_character as GoodgameMovieClip;
         _loc1_.clear();
         WodPicHelper.addWodPicWithClassName(this.getCharWodName(this._starterItemVO.npcID,GalaxyModel.ownerData.getOwnInfoVO().factionId),_loc1_,0,0,this.CHAR_SCALE,true);
         if(this._orientRight)
         {
            _loc1_.scaleX *= -1;
         }
         GoodgameTextFieldManager.getInstance().saveAndSetText(this._item.txt_copy_dialog,this._starterItemVO.textID);
         this._item.cacheAsBitmap = true;
      }
      
      private function getCharWodName(param1:int, param2:int = -1) : String
      {
         var _loc3_:String = "Npc_";
         if(param1 == 1)
         {
            _loc3_ += String(param1) + "_" + String(param2) + "_Preview";
         }
         else
         {
            _loc3_ += String(param1) + "_Preview";
         }
         return _loc3_;
      }
      
      public function get item() : QuestNewDialogEntry
      {
         return this._item;
      }
   }
}

