package com.goodgamestudios.galaxy.view.components.quest
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.quest.starter.StarterItemVO;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import flash.geom.Point;
   
   public class GalaxyQuestDialogItem
   {
      
      private const ORIENT_LEFT:int = 1;
      
      private const ORIENT_RIGHT:int = 2;
      
      private const TF_POSI_LEFT:Point = new Point(73.2,1.45);
      
      private const TF_POSI_RIGHT:Point = new Point(3,1.45);
      
      private const CHAR_POSI_LEFT:Point = new Point(0,-0.5);
      
      private const CHAR_POSI_RIGHT:Point = new Point(243,-0.5);
      
      private const CHAR_SCALE:Number = 0.6;
      
      private var _item:QuestDialogItem;
      
      private var _flipSides:Boolean;
      
      private var _starterItemVO:StarterItemVO;
      
      public function GalaxyQuestDialogItem(param1:QuestDialogItem, param2:StarterItemVO, param3:Boolean = false)
      {
         super();
         this._item = param1;
         this._item.mouseChildren = this._item.mouseEnabled = false;
         this._flipSides = param3;
         this._starterItemVO = param2;
         this.initItem();
      }
      
      private function initItem() : void
      {
         this.initOrientation();
         this.setValuesFromVO();
      }
      
      private function initOrientation() : void
      {
         if(!this._flipSides)
         {
            this._item.gotoAndStop(this.ORIENT_LEFT);
            this._item.txt_copy_dialog.x = this.TF_POSI_LEFT.x;
            this._item.txt_copy_dialog.y = this.TF_POSI_LEFT.y;
            this._item.icon_character.x = this.CHAR_POSI_LEFT.x;
            this._item.icon_character.y = this.CHAR_POSI_LEFT.y;
         }
         else
         {
            this._item.gotoAndStop(this.ORIENT_RIGHT);
            this._item.txt_copy_dialog.x = this.TF_POSI_RIGHT.x;
            this._item.txt_copy_dialog.y = this.TF_POSI_RIGHT.y;
            this._item.icon_character.x = this.CHAR_POSI_RIGHT.x;
            this._item.icon_character.y = this.CHAR_POSI_RIGHT.y;
         }
      }
      
      private function setValuesFromVO() : void
      {
         var _loc1_:GoodgameMovieClip = this._item.icon_character.charHolder as GoodgameMovieClip;
         _loc1_.clear();
         WodPicHelper.addWodPicWithClassName(this.getCharWodName(this._starterItemVO.npcID,GalaxyModel.ownerData.getOwnInfoVO().factionId),_loc1_);
         _loc1_.scaleX = _loc1_.scaleY = this.CHAR_SCALE;
         this._item.icon_character.gotoAndStop(this.getBackgroundId(this._starterItemVO.npcID));
         GoodgameTextFieldManager.getInstance().saveAndSetText(this._item.txt_copy_dialog,this._starterItemVO.textID);
      }
      
      private function getBackgroundId(param1:int) : int
      {
         switch(param1)
         {
            case 3:
               return 1;
            case 0:
               return 2;
            case 2:
               return 2;
            case 4:
               return 2;
            case 5:
               return 2;
            case 6:
               return 3;
            case 8:
               return 4;
            case 9:
               return 5;
            case 7:
               return 6;
            default:
               return 1;
         }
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
      
      public function get item() : QuestDialogItem
      {
         return this._item;
      }
   }
}

