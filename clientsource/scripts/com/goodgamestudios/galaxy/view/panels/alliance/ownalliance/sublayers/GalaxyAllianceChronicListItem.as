package com.goodgamestudios.galaxy.view.panels.alliance.ownalliance.sublayers
{
   import com.goodgamestudios.galaxy.model.components.GalaxyScrollItem;
   import com.goodgamestudios.galaxy.model.components.alliance.proxy.IAllianceChronicProxy;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceChronicEntryScrollItemVO;
   import flash.display.MovieClip;
   
   public class GalaxyAllianceChronicListItem extends GalaxyScrollItem
   {
      
      public function GalaxyAllianceChronicListItem(param1:MovieClip)
      {
         super(param1);
      }
      
      override protected function customFillItem() : void
      {
         super.customFillItem();
         var _loc1_:IAllianceChronicProxy = (scrollItemVO as AllianceChronicEntryScrollItemVO).allianceChronicProxy;
         textfieldManager.setText(this.item.txt_clock,_loc1_.clockString);
         textfieldManager.setText(this.item.txt_date,_loc1_.dateString);
         textfieldManager.saveAndSetText(this.item.txt_event,_loc1_.chronicTextID,_loc1_.textParams);
         textfieldManager.setText(this.item.txt_player_name,_loc1_.playerName);
      }
      
      public function get item() : AllianceChronicListItem
      {
         return disp as AllianceChronicListItem;
      }
   }
}

