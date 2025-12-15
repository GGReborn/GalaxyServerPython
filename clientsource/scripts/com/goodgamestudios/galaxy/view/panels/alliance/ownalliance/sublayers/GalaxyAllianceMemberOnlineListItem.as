package com.goodgamestudios.galaxy.view.panels.alliance.ownalliance.sublayers
{
   import com.goodgamestudios.galaxy.model.components.GalaxyScrollItem;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceMemberOnlineListScrollItemVO;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceMemberVO;
   import flash.display.MovieClip;
   
   public class GalaxyAllianceMemberOnlineListItem extends GalaxyScrollItem
   {
      
      public function GalaxyAllianceMemberOnlineListItem(param1:MovieClip)
      {
         super(param1);
         this.item.buttonMode = this.item.useHandCursor = true;
      }
      
      override protected function customFillItem() : void
      {
         var _loc1_:AllianceMemberVO = (scrollItemVO as AllianceMemberOnlineListScrollItemVO).memberVO;
         textfieldManager.setText(this.item.txt_member_name,_loc1_.name,false);
         if(_loc1_.isOnline)
         {
            this.item.icon_online.gotoAndStop(2);
         }
         else
         {
            this.item.icon_online.gotoAndStop(1);
         }
      }
      
      public function get item() : MemberOnlineListItem
      {
         return disp as MemberOnlineListItem;
      }
   }
}

