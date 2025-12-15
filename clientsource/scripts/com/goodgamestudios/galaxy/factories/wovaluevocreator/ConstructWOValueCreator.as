package com.goodgamestudios.galaxy.factories.wovaluevocreator
{
   import com.goodgamestudios.galaxy.constants.Constants_Alliance;
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceEffectVO;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BuildComponent;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   
   public class ConstructWOValueCreator implements IGalaxyWOValueVOCreator
   {
      
      public function ConstructWOValueCreator()
      {
         super();
      }
      
      public function createWOValueVO(param1:GalaxyWorldObjectVO, param2:int = 1) : GalaxyWOValueVO
      {
         var _loc3_:GalaxyWOValueVO = null;
         var _loc4_:BuildComponent = null;
         var _loc5_:AllianceEffectVO = null;
         var _loc6_:Number = NaN;
         var _loc7_:String = null;
         _loc4_ = param1.getComponent(BuildComponent.TYPE) as BuildComponent;
         if((Boolean(_loc4_)) && param1.group == GalaxyWorldObjectCreator.GROUP_UNIT)
         {
            _loc3_ = new GalaxyWOValueVO();
            _loc3_.enough = true;
            _loc3_.sourceValue = _loc4_.buildDurationFromXml * param2;
            _loc3_.type = Constants_XML_Ids.TERMS_DURATION_CONSTRUCT;
            _loc3_.icon = Icon_Time;
            _loc5_ = GalaxyModel.ownAllianceData.getEffectByType(Constants_Alliance.EFFECT_TIME_BONUS_UNIT_PRODUCTION);
            if(_loc5_)
            {
               _loc3_.allianceEffect = _loc5_.value;
            }
            _loc6_ = _loc4_.buildDurationFromXml - Math.round(_loc3_.allianceEffect / 100 * _loc4_.buildDurationFromXml);
            _loc7_ = TimeStringHelper.getShortTimeString(param2 * _loc6_ * Constants_Time.SEC2MILLISEC,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT);
            _loc3_.value = _loc7_;
            return _loc3_;
         }
         return null;
      }
   }
}

