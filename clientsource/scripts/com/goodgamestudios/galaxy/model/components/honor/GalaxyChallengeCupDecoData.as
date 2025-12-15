package com.goodgamestudios.galaxy.model.components.honor
{
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import flash.utils.Dictionary;
   
   public class GalaxyChallengeCupDecoData
   {
      
      private var _challengeCupDecos:Dictionary;
      
      public function GalaxyChallengeCupDecoData()
      {
         super();
         this.createChallengeCupDecos();
      }
      
      private function createChallengeCupDecos() : void
      {
         var _loc1_:WodElementVO = null;
         var _loc2_:String = null;
         this._challengeCupDecos = new Dictionary();
         for each(_loc1_ in GalaxyModel.worldObjectData.wodXmlElements)
         {
            if(!(_loc1_.node == GalaxyWodData.WODS && _loc1_.group == GalaxyWorldObjectCreator.GROUP_BUILDING && _loc1_.type == GalaxyWorldObjectCreator.TYPE_DECORATION))
            {
               continue;
            }
            _loc2_ = _loc1_.xmlElement.attribute("asset").toString();
            switch(_loc2_)
            {
               case GalaxyWorldObjectCreator.NAME_CHALLENGECUPGOLD:
               case GalaxyWorldObjectCreator.NAME_CHALLENGECUPSILVER:
               case GalaxyWorldObjectCreator.NAME_CHALLENGECUPBRONZE:
                  this._challengeCupDecos[_loc2_] = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.WODS,_loc1_.wodID);
            }
         }
      }
      
      public function getChallengeCupDecoVOByName(param1:String) : GalaxyWorldObjectVO
      {
         return this._challengeCupDecos[param1];
      }
      
      public function isBuildingChallengeCup(param1:GalaxyWorldObjectVO) : Boolean
      {
         var _loc2_:GalaxyWorldObjectVO = null;
         for each(_loc2_ in this._challengeCupDecos)
         {
            if(param1.wodId == _loc2_.wodId)
            {
               return true;
            }
         }
         return false;
      }
   }
}

