package com.goodgamestudios.galaxy.model.components.quest.condition
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.ResearchComponent;
   
   public class ResearchCondition extends AbstractCondition
   {
      
      private var baseId:int;
      
      private var objectLevel:int;
      
      public function ResearchCondition()
      {
         super();
      }
      
      override public function getConditionTextParams() : Array
      {
         var _loc1_:GalaxyWorldObjectVO = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.TECHS,this.baseId) as GalaxyWorldObjectVO;
         var _loc2_:ResearchComponent = _loc1_.getComponent(ResearchComponent.TYPE) as ResearchComponent;
         var _loc3_:int = _loc2_.unlocksWodID;
         var _loc4_:String = getItemNamebyBaseID(_loc3_);
         _loc1_.destroy();
         return [_loc4_,this.objectLevel];
      }
      
      override public function getConditionTextID() : String
      {
         return createTextIDbyParams([this.baseId,this.objectLevel]);
      }
      
      override public function get symbol() : Class
      {
         return Info_QuestCondition_Research;
      }
      
      override public function parseCondition(param1:Array) : void
      {
         var _loc2_:Array = null;
         var _loc3_:String = null;
         super.parseCondition(param1);
         while(param1.length > 0)
         {
            _loc2_ = getNextKeyValuePair(param1);
            _loc3_ = _loc2_[0] as String;
            switch(_loc3_)
            {
               case TARGET_A:
                  this.baseId = parseInt(_loc2_[1]);
                  break;
               case TARGET_B:
                  this.objectLevel = parseInt(_loc2_[1]);
            }
         }
      }
   }
}

