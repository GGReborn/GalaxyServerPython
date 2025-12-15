package com.goodgamestudios.galaxy.factories
{
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceEffectVO;
   import com.goodgamestudios.galaxy.model.components.basic.WodElementVO;
   
   public class AllianceEffectVOCreator
   {
      
      public static const GROUP_ID:String = "Alliance";
      
      public function AllianceEffectVOCreator()
      {
         super();
      }
      
      public function create(param1:WodElementVO) : AllianceEffectVO
      {
         if(param1.group != GROUP_ID)
         {
            return null;
         }
         var _loc2_:XML = param1.xmlElement;
         var _loc3_:AllianceEffectVO = new AllianceEffectVO();
         _loc3_.active = parseInt(_loc2_.attribute("active"));
         _loc3_.costPremium = parseInt(_loc2_.attribute("costDarkmatter"));
         _loc3_.costSilicon = parseInt(_loc2_.attribute("costSilicon"));
         _loc3_.costTitan = parseInt(_loc2_.attribute("costTitanium"));
         _loc3_.costEnergy = parseInt(_loc2_.attribute("costEnergy"));
         _loc3_.effectType = _loc2_.attribute("effectType");
         _loc3_.type = _loc2_.attribute("type");
         _loc3_.eventID = parseInt(_loc2_.attribute("eventID"));
         _loc3_.group = _loc2_.attribute("group");
         _loc3_.name = _loc2_.attribute("name");
         _loc3_.step = parseInt(_loc2_.attribute("step"));
         _loc3_.value = parseInt(_loc2_.attribute("value"));
         _loc3_.wodID = parseInt(_loc2_.attribute("wodID"));
         _loc3_.maxValue = parseInt(_loc2_.attribute("valueMax"));
         _loc3_.sortId = parseInt(_loc2_.attribute("sortID"));
         return _loc3_;
      }
   }
}

