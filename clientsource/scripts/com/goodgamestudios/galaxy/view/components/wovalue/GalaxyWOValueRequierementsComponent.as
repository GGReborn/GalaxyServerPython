package com.goodgamestudios.galaxy.view.components.wovalue
{
   import com.goodgamestudios.basic.view.BasicCustomCursor;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.factories.wovaluevocreator.BuildWOValueVOCreator;
   import com.goodgamestudios.galaxy.factories.wovaluevocreator.ConstructWOValueCreator;
   import com.goodgamestudios.galaxy.factories.wovaluevocreator.IGalaxyWOValueVOCreator;
   import com.goodgamestudios.galaxy.factories.wovaluevocreator.PopulationCostWOValueVOCreator;
   import com.goodgamestudios.galaxy.factories.wovaluevocreator.RequieredHQRankWOValueVOCreator;
   import com.goodgamestudios.galaxy.factories.wovaluevocreator.RequieredTechRankWOValueVOCreator;
   import com.goodgamestudios.galaxy.factories.wovaluevocreator.SizeWOValueVOCreator;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyBuildingIconElementToolTip;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyIconAdvancedToolTipProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.LevelComponent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyWOValueRequierementsComponent extends GalaxyFlashUIComponent
   {
      
      protected var amount:int;
      
      protected const MAXVALUES:int = 4;
      
      public function GalaxyWOValueRequierementsComponent(param1:MovieClip)
      {
         super(param1);
         param1.mouseChildren = true;
         param1.mouseEnabled = true;
      }
      
      override protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:GalaxyTooltipVO = null;
         super.onMouseOver(param1);
         if(param1.target is WOValueResourceComponentItem && Boolean(param1.target.toolTipProperties))
         {
            _loc2_ = param1.target as MovieClip;
            _loc3_ = new GalaxyTooltipVO();
            _loc3_.advancedTooltipProperties = _loc2_.toolTipProperties;
            _loc3_.advancedTooltipID = GalaxyBuildingIconElementToolTip.NAME;
            _loc3_.cursorStyle = BasicCustomCursor.CURSOR_ARROW;
            layoutManager.tooltipManager.showAdvancedTooltip(_loc3_,param1.target as DisplayObject);
         }
      }
      
      override protected function onMouseOut(param1:MouseEvent) : void
      {
         if(param1.target is WOValueResourceComponentItem)
         {
            layoutManager.tooltipManager.hideAdvancedTooltip();
         }
         super.onMouseOut(param1);
      }
      
      public function addValues(param1:GalaxyWorldObjectVO, param2:int = 1) : void
      {
         var _loc3_:Vector.<GalaxyWOValueVO> = null;
         var _loc4_:WOValueResourceComponentItem = null;
         var _loc5_:int = 0;
         this.clearValues();
         this.amount = param2;
         if(param1)
         {
            textfieldManager.saveAndSetText(this.component.txt_resources,Constants_XML_Ids.TERMS_COPY_REQUIREMENTS);
            _loc3_ = this.collectValues(param1);
            if(_loc3_.length == 0)
            {
               _loc4_ = this.component.getChildByName("v0") as WOValueResourceComponentItem;
               _loc4_.iconHolder.mouseChildren = false;
               _loc4_.iconHolder.mouseEnabled = true;
               textfieldManager.saveAndSetText(_loc4_.txt_value,Constants_XML_Ids.TERMS_NOT_REQUIRED);
               _loc4_.visible = true;
            }
            else
            {
               _loc5_ = 0;
               while(_loc5_ < _loc3_.length)
               {
                  _loc4_ = this.component.getChildByName("v" + _loc5_) as WOValueResourceComponentItem;
                  _loc4_.iconHolder.mouseChildren = false;
                  this.setToolTipByType(_loc4_,_loc3_[_loc5_],param1);
                  _loc4_.iconHolder.replaceIcon(_loc3_[_loc5_].icon);
                  textfieldManager.setText(_loc4_.txt_value,_loc3_[_loc5_].value.toString());
                  _loc4_.notEnough.visible = !_loc3_[_loc5_].enough;
                  _loc4_.visible = true;
                  _loc4_.useHandCursor = false;
                  _loc5_++;
               }
            }
         }
      }
      
      private function setToolTipByType(param1:WOValueResourceComponentItem, param2:GalaxyWOValueVO, param3:GalaxyWorldObjectVO) : void
      {
         var _loc4_:GalaxyIconAdvancedToolTipProperties = null;
         if(param2.type == Constants_XML_Ids.TERMS_DURATION_BUILD || param2.type == Constants_XML_Ids.TERMS_DURATION_CONSTRUCT)
         {
            _loc4_ = new GalaxyIconAdvancedToolTipProperties(param2);
            _loc4_.level = this.getLevelOfVO(param3);
            param1.toolTipProperties = _loc4_;
            param1.mouseChildren = false;
            param1.iconHolder.toolTipText = null;
         }
         else
         {
            param1.mouseChildren = true;
            param1.iconHolder.toolTipText = param2.type;
            param1.toolTipProperties = null;
         }
      }
      
      private function getLevelOfVO(param1:GalaxyWorldObjectVO) : int
      {
         var _loc2_:LevelComponent = param1.getComponent(LevelComponent.TYPE) as LevelComponent;
         if(_loc2_)
         {
            return _loc2_.level;
         }
         return -1;
      }
      
      protected function collectValues(param1:GalaxyWorldObjectVO) : Vector.<GalaxyWOValueVO>
      {
         var _loc3_:IGalaxyWOValueVOCreator = null;
         var _loc4_:GalaxyWOValueVO = null;
         var _loc2_:Vector.<GalaxyWOValueVO> = new Vector.<GalaxyWOValueVO>();
         _loc3_ = new PopulationCostWOValueVOCreator();
         _loc4_ = _loc3_.createWOValueVO(param1);
         this.addValue(_loc4_,_loc2_);
         _loc3_ = new RequieredHQRankWOValueVOCreator();
         _loc4_ = _loc3_.createWOValueVO(param1);
         this.addValue(_loc4_,_loc2_);
         _loc3_ = new RequieredTechRankWOValueVOCreator();
         _loc4_ = _loc3_.createWOValueVO(param1);
         this.addValue(_loc4_,_loc2_);
         _loc3_ = new SizeWOValueVOCreator();
         _loc4_ = _loc3_.createWOValueVO(param1,this.amount);
         this.addValue(_loc4_,_loc2_);
         _loc3_ = new BuildWOValueVOCreator();
         _loc4_ = _loc3_.createWOValueVO(param1);
         this.addValue(_loc4_,_loc2_);
         _loc3_ = new ConstructWOValueCreator();
         _loc4_ = _loc3_.createWOValueVO(param1,this.amount);
         this.addValue(_loc4_,_loc2_);
         return _loc2_;
      }
      
      private function addValue(param1:GalaxyWOValueVO, param2:Vector.<GalaxyWOValueVO>) : void
      {
         if(param1)
         {
            param2.push(param1);
         }
      }
      
      private function clearValues() : void
      {
         var _loc2_:WOValueResourceComponentItem = null;
         textfieldManager.setText(this.component.txt_resources,"");
         var _loc1_:int = 0;
         while(_loc1_ < this.MAXVALUES)
         {
            _loc2_ = this.component.getChildByName("v" + _loc1_) as WOValueResourceComponentItem;
            _loc2_.iconHolder.clear();
            textfieldManager.setText(_loc2_.txt_value,"");
            _loc2_.visible = false;
            _loc1_++;
         }
      }
      
      protected function get component() : MovieClip
      {
         return disp as WOValueResourceComponent;
      }
   }
}

