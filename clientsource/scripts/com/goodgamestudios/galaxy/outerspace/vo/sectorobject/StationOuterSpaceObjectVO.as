package com.goodgamestudios.galaxy.outerspace.vo.sectorobject
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.outerspace.vo.InteractiveOuterSpaceObjectVO;
   
   public class StationOuterSpaceObjectVO extends InteractiveOuterSpaceObjectVO
   {
      
      public function StationOuterSpaceObjectVO()
      {
         super();
         name = "Station";
         group = "OuterSpaceObject";
      }
      
      override public function get isVisibleOnMap() : Boolean
      {
         if(_ownerInfo)
         {
            return _ownerInfo.playerID > 0;
         }
         return false;
      }
      
      override public function canBeTroupsSended() : Boolean
      {
         if(isOwnMapobject && GalaxyModel.userData.hasOutposts)
         {
            return true;
         }
         return false;
      }
      
      override public function canBeSupported() : Boolean
      {
         return true;
      }
      
      override public function canBeAttacked() : Boolean
      {
         return true;
      }
      
      override public function get canBeTraded() : Boolean
      {
         return isOwnMapobject && GalaxyModel.userData.hasOutposts || !isOwnMapobject;
      }
      
      override public function get canBeVisited() : Boolean
      {
         return true;
      }
      
      override public function get canBeSpyed() : Boolean
      {
         return !isOwnMapobject;
      }
      
      override public function get hasOtherPlayerInfo() : Boolean
      {
         return !isOwnMapobject;
      }
   }
}

