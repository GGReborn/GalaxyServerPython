package com.goodgamestudios.galaxy.model.components.quest.condition
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   
   public class ExtraModuleOwnCondition extends AbstractCondition
   {
      
      private var extraModuleID:String;
      
      private var forBaseID:String;
      
      public function ExtraModuleOwnCondition()
      {
         super();
      }
      
      override public function getConditionTextParams() : Array
      {
         var _loc2_:GalaxyWorldObjectVO = null;
         var _loc3_:StringComponent = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc1_:Array = [];
         if(this.extraModuleID)
         {
            _loc2_ = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.MODULES,parseInt(this.extraModuleID)) as GalaxyWorldObjectVO;
            _loc3_ = _loc2_.getComponent(StringComponent.TYPE) as StringComponent;
            _loc4_ = _loc3_.textId;
            _loc5_ = _loc4_ + Constants_XML_Ids.MODULE_NAME;
            _loc2_.destroy();
            _loc1_.push(_loc5_);
         }
         if(this.forBaseID)
         {
            _loc6_ = getItemNamebyBaseID(parseInt(this.forBaseID));
            _loc1_.push(_loc6_);
         }
         _loc1_.push(requiredValue);
         return _loc1_;
      }
      
      override public function get symbol() : Class
      {
         return Info_QuestCondition_ActivateModule;
      }
      
      override public function getConditionTextID() : String
      {
         return createTextIDbyParams([this.extraModuleID,this.forBaseID]);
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
                  this.extraModuleID = _loc2_[1];
                  break;
               case TARGET_B:
                  this.forBaseID = _loc2_[1];
            }
         }
      }
   }
}

