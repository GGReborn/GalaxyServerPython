package com.goodgamestudios.galaxy.factories
{
   import com.goodgamestudios.basic.view.BasicCustomCursor;
   import com.goodgamestudios.galaxy.constants.Constants_Resources;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.quest.RewardVO;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyDynamicElementTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxySingleLineAdvancedTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFull;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementHeader;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementPlaceHolder;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementRightText;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyDynamicElementTooltipProperties;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyTextLineAdvancedTooltipProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.AmmoPackageComponent;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.DurationComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ResourceGainComponent;
   import com.goodgamestudios.galaxy.world.vo.component.boostcomponent.BoostComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.AmmoPackageStringComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.BoosterStringComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.ResourcePackageStringComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   
   public class GalaxyRewardCreator
   {
      
      protected static var rewardCreator:GalaxyRewardCreator;
      
      public static const SEPERATOR_DOLLAR:String = "$";
      
      public static const SEPERATOR_EXCLAMATION:String = "!";
      
      public static const SEPERATOR_COLON:String = ":";
      
      public function GalaxyRewardCreator(param1:SingletonEnforcer)
      {
         super();
      }
      
      public static function getInstance() : GalaxyRewardCreator
      {
         if(rewardCreator == null)
         {
            rewardCreator = new GalaxyRewardCreator(new SingletonEnforcer());
         }
         return rewardCreator;
      }
      
      public function createRewardVObyRewardType(param1:String, param2:int = 0) : RewardVO
      {
         var _loc3_:RewardVO = null;
         var _loc4_:int = parseInt(param1);
         if((Boolean(_loc4_)) && GalaxyModel.worldObjectData.searchVOByWOD(_loc4_))
         {
            _loc3_ = this.createRewardVObyWodId(_loc4_,param2);
         }
         else
         {
            _loc3_ = new RewardVO();
            _loc3_.rewardAmount = param2;
            _loc3_.icon = this.getIconType(param1);
            _loc3_.toolTipProperty = this.toolTipObject(param1);
         }
         _loc3_.rewardType = param1;
         return _loc3_;
      }
      
      private function createRewardVObyWodId(param1:int, param2:int = 0) : RewardVO
      {
         var _loc3_:RewardVO = new RewardVO();
         _loc3_.rewardAmount = param2;
         var _loc4_:GalaxyWorldObjectVO = GalaxyModel.worldObjectData.createVObyWOD(param1) as GalaxyWorldObjectVO;
         _loc3_.icon = this.getIconTypeByGroup(_loc4_);
         _loc3_.toolTipProperty = this.toolTipPropertyByWodId(_loc4_,param2);
         return _loc3_;
      }
      
      private function getIconTypeByGroup(param1:GalaxyWorldObjectVO) : DisplayObject
      {
         var _loc2_:DisplayObject = null;
         var _loc3_:StringComponent = null;
         var _loc4_:* = null;
         var _loc5_:BoosterStringComponent = null;
         var _loc6_:ResourcePackageStringComponent = null;
         var _loc7_:AmmoPackageStringComponent = null;
         switch(param1.group)
         {
            case GalaxyWorldObjectCreator.GROUP_BUILDING:
               _loc3_ = param1.getComponent(StringComponent.TYPE) as StringComponent;
               _loc2_ = new MovieClip();
               WodPicHelper.addWodPicWithClassName(_loc3_.getPreviewClipClassName,_loc2_ as MovieClip,0,0,0.25);
               break;
            case GalaxyWorldObjectCreator.GROUP_UNIT:
               _loc2_ = new MovieClip();
               _loc4_ = param1.name + "_" + param1.type + "_Preview";
               WodPicHelper.addWodPicWithClassName(_loc4_,_loc2_ as MovieClip,0,0,0.14);
               break;
            case GalaxyWorldObjectCreator.GROUP_CONSUMABLES:
               _loc2_ = new MovieClip();
               if(param1.type == GalaxyWorldObjectCreator.TYPE_RESOURCEPACKAGE)
               {
                  _loc6_ = param1.getComponent(StringComponent.TYPE) as ResourcePackageStringComponent;
                  WodPicHelper.addWodPicWithClassName(_loc6_.className,_loc2_ as MovieClip,0,0,0.45,true);
                  break;
               }
               if(param1.type == GalaxyWorldObjectCreator.TYPE_AMMUNITIONPACKAGE)
               {
                  _loc7_ = param1.getComponent(StringComponent.TYPE) as AmmoPackageStringComponent;
                  WodPicHelper.addWodPicWithClassName(_loc7_.className,_loc2_ as MovieClip,0,0,0.15,false);
                  break;
               }
               WodPicHelper.addWodPicWithClassName(param1.type + "_" + param1.name + "_" + param1.wodId,_loc2_ as MovieClip,0,0,1,true);
               break;
            case GalaxyWorldObjectCreator.GROUP_BOOSTER:
               _loc2_ = new MovieClip();
               _loc5_ = param1.getComponent(StringComponent.TYPE) as BoosterStringComponent;
               WodPicHelper.addWodPicWithClassName(_loc5_.assetClassName,_loc2_ as MovieClip,0,0,0.25);
         }
         return _loc2_;
      }
      
      private function getIconType(param1:String) : DisplayObject
      {
         var _loc2_:DisplayObject = null;
         switch(param1)
         {
            case Constants_Resources.SILICON:
            case Constants_Resources.SILICON_SHORT:
               _loc2_ = new Icon_Silicon();
               break;
            case Constants_Resources.TITAN:
            case Constants_Resources.TITAN_SHORT:
               _loc2_ = new Icon_Titan();
               break;
            case Constants_Resources.ENERGY:
            case Constants_Resources.ENERGY_SHORT:
               _loc2_ = new Icon_Energy();
               break;
            case Constants_Resources.PREMIUM:
               _loc2_ = new Icon_Premium();
               break;
            case "XP":
               _loc2_ = new Icon_XP();
               break;
            case "Honor":
               _loc2_ = new Icon_Honor();
         }
         return _loc2_;
      }
      
      private function toolTipPropertyByWodId(param1:GalaxyWorldObjectVO, param2:int = 0) : Object
      {
         var _loc4_:Vector.<IDynamicToolTipElement> = null;
         var _loc5_:BoostComponent = null;
         var _loc7_:StringComponent = null;
         var _loc8_:DurationComponent = null;
         var _loc9_:ResourcePackageStringComponent = null;
         var _loc10_:ResourceGainComponent = null;
         var _loc11_:AmmoPackageComponent = null;
         var _loc12_:String = null;
         var _loc13_:AmmoPackageComponent = null;
         var _loc3_:Object = null;
         var _loc6_:BaseDefinitionComponent = param1.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         switch(param1.group)
         {
            case GalaxyWorldObjectCreator.GROUP_BUILDING:
               _loc3_ = new GalaxyTooltipVO();
               _loc3_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
               _loc3_.cursorStyle = BasicCustomCursor.CURSOR_ARROW;
               _loc4_ = new Vector.<IDynamicToolTipElement>();
               _loc4_.push(new DynamicToolTipElementHeader(_loc6_.baseID + Constants_XML_Ids.BUILDING_NAME));
               _loc4_.push(new DynamicToolTipElementRightText(Constants_XML_Ids.DECORATION_TT_SHORT_INFO));
               _loc5_ = param1.getComponent(BoostComponent.TYPE) as BoostComponent;
               _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.BUILDMENU_TT_DECORATION_EFFECT_VALUE,[_loc5_.boostValue],null,new Icon_BoosterDeco()));
               _loc3_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc4_);
               break;
            case GalaxyWorldObjectCreator.GROUP_UNIT:
               _loc3_ = new GalaxyTooltipVO();
               _loc3_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
               _loc3_.cursorStyle = BasicCustomCursor.CURSOR_ARROW;
               _loc4_ = new Vector.<IDynamicToolTipElement>();
               _loc4_.push(new DynamicToolTipElementHeader(_loc6_.baseID + Constants_XML_Ids.UNIT_NAME));
               _loc4_.push(new DynamicToolTipElementRightText(_loc6_.baseID + Constants_XML_Ids.UNIT_SHORT_INFO));
               _loc3_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc4_);
               break;
            case GalaxyWorldObjectCreator.GROUP_CONSUMABLES:
               _loc3_ = new GalaxyTooltipVO();
               _loc3_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
               _loc3_.cursorStyle = BasicCustomCursor.CURSOR_ARROW;
               _loc4_ = new Vector.<IDynamicToolTipElement>();
               if(param1.type == GalaxyWorldObjectCreator.TYPE_RESOURCEPACKAGE)
               {
                  _loc9_ = param1.getComponent(StringComponent.TYPE) as ResourcePackageStringComponent;
                  _loc4_.push(new DynamicToolTipElementHeader(_loc9_.nameText));
                  _loc4_.push(new DynamicToolTipElementRightText(_loc9_.infoText));
                  _loc10_ = param1.getComponent(ResourceGainComponent.TYPE) as ResourceGainComponent;
                  if(_loc10_.gainTitan > 0)
                  {
                     _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_RESOURCE_TITAN,null,_loc10_.gainTitan,new Icon_Titan()));
                  }
                  if(_loc10_.gainSilicon > 0)
                  {
                     _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_RESOURCE_SILICON,null,_loc10_.gainSilicon,new Icon_Silicon()));
                  }
                  if(_loc10_.gainEnergy > 0)
                  {
                     _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_RESOURCE_ENERGY,null,_loc10_.gainEnergy,new Icon_Energy()));
                  }
               }
               else if(param1.type == GalaxyWorldObjectCreator.TYPE_AMMUNITIONPACKAGE)
               {
                  _loc11_ = param1.getComponent(AmmoPackageComponent.TYPE) as AmmoPackageComponent;
                  _loc12_ = _loc11_.ammunitionBaseID + Constants_XML_Ids.AMMO_NAME;
                  _loc4_.push(new DynamicToolTipElementHeader(_loc12_));
                  _loc13_ = param1.getComponent(AmmoPackageComponent.TYPE) as AmmoPackageComponent;
                  _loc4_.push(new DynamicToolTipElementFull(Constants_XML_Ids.TERMS_TT_AMMO_SHOTS,null,_loc13_.count,new Icon_Ammo()));
               }
               else
               {
                  _loc4_.push(new DynamicToolTipElementHeader(param1.wodId + Constants_XML_Ids.PREMIUMSHOP_GENERAL_NAME));
                  _loc4_.push(new DynamicToolTipElementRightText(param1.wodId + Constants_XML_Ids.PREMIUMSHOP_GENERAL_SHORT_INFO));
               }
               _loc3_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc4_);
               break;
            case GalaxyWorldObjectCreator.GROUP_BOOSTER:
               _loc7_ = param1.getComponent(StringComponent.TYPE) as StringComponent;
               _loc8_ = param1.getComponent(DurationComponent.TYPE) as DurationComponent;
               _loc5_ = param1.getComponent(BoostComponent.TYPE) as BoostComponent;
               _loc3_ = new GalaxyTooltipVO();
               _loc3_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
               _loc3_.cursorStyle = BasicCustomCursor.CURSOR_ARROW;
               _loc4_ = new Vector.<IDynamicToolTipElement>();
               _loc4_.push(new DynamicToolTipElementHeader(_loc6_.baseID + Constants_XML_Ids.PREMIUM_BONUS_NAME));
               _loc4_.push(new DynamicToolTipElementRightText(_loc6_.baseID + Constants_XML_Ids.PREMIUM_BONUS_SHORT_INFO,[_loc5_.boostValue]));
               _loc4_.push(new DynamicToolTipElementPlaceHolder());
               _loc4_.push(new DynamicToolTipElementFull(_loc7_.textId + Constants_XML_Ids.PREMIUM_BONUSCATEGORY,null,_loc8_.durationString));
               _loc3_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc4_);
         }
         return _loc3_;
      }
      
      private function toolTipObject(param1:String) : Object
      {
         var _loc2_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc2_.advancedTooltipID = GalaxySingleLineAdvancedTooltip.NAME;
         _loc2_.cursorStyle = BasicCustomCursor.CURSOR_ARROW;
         switch(param1)
         {
            case Constants_Resources.SILICON:
            case Constants_Resources.SILICON_SHORT:
               _loc2_.advancedTooltipProperties = new GalaxyTextLineAdvancedTooltipProperties(Constants_XML_Ids.TERMS_RESOURCE_SILICON);
               break;
            case Constants_Resources.TITAN:
            case Constants_Resources.TITAN_SHORT:
               _loc2_.advancedTooltipProperties = new GalaxyTextLineAdvancedTooltipProperties(Constants_XML_Ids.TERMS_RESOURCE_TITAN);
               break;
            case Constants_Resources.ENERGY:
            case Constants_Resources.ENERGY_SHORT:
               _loc2_.advancedTooltipProperties = new GalaxyTextLineAdvancedTooltipProperties(Constants_XML_Ids.TERMS_RESOURCE_ENERGY);
               break;
            case Constants_Resources.PREMIUM:
               _loc2_.advancedTooltipProperties = new GalaxyTextLineAdvancedTooltipProperties(Constants_XML_Ids.TERMS_TT_PREMIUM_CURRENCY);
               break;
            case "XP":
               _loc2_.advancedTooltipProperties = new GalaxyTextLineAdvancedTooltipProperties(Constants_XML_Ids.TERMS_TT_TOTAL_XP);
               break;
            case "Honor":
               _loc2_.advancedTooltipProperties = new GalaxyTextLineAdvancedTooltipProperties(Constants_XML_Ids.TERMS_HONOR);
         }
         return _loc2_;
      }
   }
}

class SingletonEnforcer
{
   
   public function SingletonEnforcer()
   {
      super();
   }
}
