package com.goodgamestudios.galaxy.view.panels.ranking.combobox
{
   import com.goodgamestudios.graphics.utils.ColorMatrix;
   import com.goodgamestudios.ui.combobox.AComboBoxItem;
   import com.goodgamestudios.ui.combobox.IComboBoxItem;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class RankingComboBoxItem extends AComboBoxItem implements IComboBoxItem
   {
      
      protected var icon:DisplayObject;
      
      private var _type:int;
      
      public function RankingComboBoxItem(param1:DisplayObject, param2:int, param3:String)
      {
         super();
         this.icon = param1;
         this._type = param2;
         createAsset(new GalaxyComboboxItemRanking());
         this.layer.gotoAndStop(1);
         this.layer.iconHolder.addChild(param1);
         this.layer.mouseChildren = false;
         this.layer.toolTipText = param3;
      }
      
      override protected function onMouseOver(param1:MouseEvent) : void
      {
         super.onMouseOver(param1);
         if(!selected)
         {
            this.layer.gotoAndStop(2);
         }
      }
      
      override protected function onMouseOut(param1:MouseEvent) : void
      {
         super.onMouseOut(param1);
         if(!selected)
         {
            this.layer.gotoAndStop(1);
         }
      }
      
      protected function colorize(param1:uint = 8758) : void
      {
         var _loc2_:ColorMatrix = new ColorMatrix();
         _loc2_.colorize(param1,1);
         this.icon.filters = [_loc2_.filter];
      }
      
      protected function get layer() : GalaxyComboboxItemRanking
      {
         return super.disp as GalaxyComboboxItemRanking;
      }
      
      override public function select() : void
      {
         super.select();
         this.layer.gotoAndStop(3);
         this.layer.mouseEnabled = false;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      public function get toolTipText() : String
      {
         return this.layer.toolTipText;
      }
      
      public function get type() : int
      {
         return this._type;
      }
   }
}

