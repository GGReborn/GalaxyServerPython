package com.goodgamestudios.galaxy.view
{
   import com.goodgamestudios.basic.view.BasicCustomCursor;
   import com.goodgamestudios.basic.view.BasicToolTipManager;
   import com.goodgamestudios.basic.view.FlashUIComponent;
   import com.goodgamestudios.basic.view.tooltips.BasicAdvancedToolTip;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyAdvancedExpansionNormalTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyAdvancedExpansionPremiumTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyAdvancedQuestToolTip;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyBuildingAdvancedTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyBuildingIconElementToolTip;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyDynamicElementTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyIconElementToolTip;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyMultiLineAdvancedTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxySingleLineAdvancedTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyUnitAdvancedToolTip;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyUserAdvancedTooltip;
   import com.goodgamestudios.textfield.textfield.constants.GGSTextAlign;
   import com.goodgamestudios.textfield.textfield.vo.LocalizationVO;
   import com.gskinner.motion.GTween;
   import com.gskinner.motion.GTweener;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   
   public class GalaxyToolTipManager extends BasicToolTipManager
   {
      
      public static const ID_PARAM_SEPERATOR:String = "$$";
      
      public static const TOOLTIP_PADDING_BOTTOM:int = 20;
      
      protected var advancedTooltips:Dictionary;
      
      private var advancedTooltip:BasicAdvancedToolTip;
      
      private const GLOW:GlowFilter = new GlowFilter(0,1,9,9,1,1);
      
      private var galaxyToolTipVO:GalaxyTooltipVO;
      
      public function GalaxyToolTipManager(param1:Sprite)
      {
         super(param1,Tooltip_Body,Tooltip_Arrow);
         param1.mouseChildren = param1.mouseEnabled = false;
         _tooltipLayer.cacheAsBitmap = false;
         _tooltipLayer.mouseChildren = _tooltipLayer.mouseEnabled = false;
         _tooltipLayer.filters = [this.GLOW];
         this.advancedTooltips = new Dictionary();
      }
      
      override public function show(param1:Object, param2:DisplayObject = null) : void
      {
         if(param1 is GalaxyTooltipVO)
         {
            this.showAdvancedTooltip(param1 as GalaxyTooltipVO,param2);
         }
         else
         {
            this.hideAdvancedTooltip();
            super.show(param1,param2);
         }
      }
      
      override public function hide() : void
      {
         if(this.galaxyToolTipVO)
         {
            this.hideAdvancedTooltip();
         }
         else
         {
            super.hide();
         }
      }
      
      override public function destroy() : void
      {
         var _loc1_:BasicAdvancedToolTip = null;
         for each(_loc1_ in this.advancedTooltips)
         {
            _loc1_.hide();
            _loc1_.destroy();
         }
         super.destroy();
      }
      
      override protected function assignToolTipText(param1:Object) : void
      {
         var _loc2_:Array = null;
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc5_:Array = null;
         if(param1 is String)
         {
            _loc2_ = param1.split(ID_PARAM_SEPERATOR);
            _loc3_ = _loc2_.shift();
            if(_loc2_.length > 0)
            {
               _loc4_ = _loc2_[0];
               _loc5_ = _loc4_.split(",");
               if(this.registrationIsNeeded)
               {
                  _ggsTextField = textFieldManager.registerTextField(_textField,new LocalizationVO(_loc3_,_loc5_));
                  _ggsTextField.textAlign = GGSTextAlign.CENTER;
               }
               else
               {
                  _ggsTextField.textContentVO = new LocalizationVO(_loc3_,_loc5_);
               }
            }
            else if(this.registrationIsNeeded)
            {
               _ggsTextField = textFieldManager.registerTextField(_textField,new LocalizationVO(_loc3_));
               _ggsTextField.textAlign = GGSTextAlign.CENTER;
            }
            else
            {
               _ggsTextField.textContentVO = new LocalizationVO(_loc3_);
            }
         }
         else if(param1.hasOwnProperty("t"))
         {
            if(this.registrationIsNeeded)
            {
               _ggsTextField = textFieldManager.registerTextField(_textField,new LocalizationVO(param1.t,param1.p));
            }
            else
            {
               _ggsTextField.textContentVO = new LocalizationVO(param1.t,param1.p);
            }
         }
      }
      
      private function get registrationIsNeeded() : Boolean
      {
         if(_ggsTextField)
         {
            return false;
         }
         return true;
      }
      
      public function showAdvancedTooltip(param1:GalaxyTooltipVO, param2:DisplayObject = null) : void
      {
         var _loc3_:Point = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         updateTextField();
         this.hide();
         if(!param1)
         {
            return;
         }
         this.galaxyToolTipVO = param1;
         if(this.advancedTooltips[param1.advancedTooltipID])
         {
            this.advancedTooltip = this.advancedTooltips[param1.advancedTooltipID] as BasicAdvancedToolTip;
            this.advancedTooltip.setProperties(param1.advancedTooltipProperties);
         }
         else
         {
            this.advancedTooltip = this.createFlashComponent(param1.advancedTooltipID) as BasicAdvancedToolTip;
            this.advancedTooltip.disp.cacheAsBitmap = false;
            this.advancedTooltip.disp.filters = [];
            this.advancedTooltip.disp.filters = [this.GLOW];
            this.advancedTooltips[param1.advancedTooltipID] = this.advancedTooltip;
            this.advancedTooltip.setProperties(param1.advancedTooltipProperties);
            _tooltipLayer.addChild(this.advancedTooltip.disp);
         }
         if(!param1.staticOffset)
         {
            this.advancedTooltip.disp.addEventListener(Event.ENTER_FRAME,this.onEnterFrame);
         }
         else
         {
            _loc3_ = param2.localToGlobal(new Point());
            _loc4_ = _loc3_.x + param1.staticOffset.x;
            _loc5_ = _loc3_.y + param1.staticOffset.y;
            this.advancedTooltip.disp.x = _loc4_;
            this.advancedTooltip.disp.y = _loc5_;
         }
         this.advancedTooltip.disp.visible = true;
         MovieClip(this.advancedTooltip.disp).mouseChildren = false;
         MovieClip(this.advancedTooltip.disp).mouseEnabled = false;
         this.advancedTooltip.disp.alpha = 0;
         this.advancedTooltip.disp.scaleX = this.advancedTooltip.disp.scaleY = 0.7;
         GTweener.removeTweens(this.advancedTooltip.disp);
         GTweener.to(this.advancedTooltip.disp,0.1,{
            "alpha":1,
            "scaleX":1,
            "scaleY":1
         });
         if(!param2)
         {
            return;
         }
         if(param1.cursorStyle == BasicCustomCursor.CURSOR_ARROW)
         {
            if(param2 is MovieClip)
            {
               (param2 as MovieClip).buttonMode = false;
               (param2 as MovieClip).useHandCursor = false;
            }
         }
         else if(param2 is MovieClip)
         {
            (param2 as MovieClip).buttonMode = true;
            (param2 as MovieClip).useHandCursor = true;
         }
         _target = param2;
         _target.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
      }
      
      override public function hideAdvancedTooltip() : void
      {
         var _loc1_:BasicAdvancedToolTip = null;
         for each(_loc1_ in this.advancedTooltips)
         {
            if(_loc1_.isVisible())
            {
               GTweener.removeTweens(_loc1_.disp);
               GTweener.to(_loc1_.disp,0.2,{
                  "alpha":0,
                  "scaleX":0.5,
                  "scaleY":0.5
               },{"onComplete":this.completeDestroyTooltip});
            }
         }
         this.galaxyToolTipVO = null;
         if(_target)
         {
            _target.removeEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         }
      }
      
      private function completeDestroyTooltip(param1:GTween) : void
      {
         var _loc2_:BasicAdvancedToolTip = null;
         for each(_loc2_ in this.advancedTooltips)
         {
            if(_loc2_ && _loc2_.isVisible() && _loc2_.disp.scaleX == 0.5)
            {
               this.hideTooltip(_loc2_);
            }
         }
      }
      
      private function hideTooltip(param1:BasicAdvancedToolTip) : void
      {
         GTweener.removeTweens(param1.disp);
         param1.disp.removeEventListener(Event.ENTER_FRAME,this.onEnterFrame);
         param1.hide();
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         if(!this.advancedTooltip.disp)
         {
            return;
         }
         if(!disp.stage)
         {
            this.hideTooltip(this.advancedTooltip);
            return;
         }
         this.advancedTooltip.disp.x = _tooltipLayer.mouseX + 20;
         this.advancedTooltip.disp.y = _tooltipLayer.mouseY + 20;
         if(this.advancedTooltip.disp.y + this.advancedTooltip.disp.height > disp.stage.stageHeight - GalaxyToolTipManager.TOOLTIP_PADDING_BOTTOM)
         {
            this.advancedTooltip.disp.y = disp.stage.stageHeight - this.advancedTooltip.disp.height - GalaxyToolTipManager.TOOLTIP_PADDING_BOTTOM;
         }
         if(this.advancedTooltip.disp.x + this.advancedTooltip.disp.width > disp.stage.stageWidth)
         {
            this.advancedTooltip.disp.x = disp.stage.stageWidth - this.advancedTooltip.disp.width;
         }
      }
      
      override protected function onMouseDown(param1:MouseEvent) : void
      {
         this.hideAdvancedTooltip();
         super.onMouseDown(param1);
      }
      
      private function createFlashComponent(param1:String) : FlashUIComponent
      {
         switch(param1)
         {
            case GalaxyMultiLineAdvancedTooltip.NAME:
               return new GalaxyMultiLineAdvancedTooltip(new MultiLineTooltip());
            case GalaxySingleLineAdvancedTooltip.NAME:
               return new GalaxySingleLineAdvancedTooltip(new SingleLineTooltip());
            case GalaxyUnitAdvancedToolTip.NAME:
               return new GalaxyUnitAdvancedToolTip(new WorldObjectInfoTooltip());
            case GalaxyAdvancedExpansionPremiumTooltip.NAME:
               return new GalaxyAdvancedExpansionPremiumTooltip(new ExpansionTooltipPremium());
            case GalaxyAdvancedExpansionNormalTooltip.NAME:
               return new GalaxyAdvancedExpansionNormalTooltip(new ExpansionTooltipNormal());
            case GalaxyIconElementToolTip.NAME:
               return new GalaxyIconElementToolTip(new IconToolTip());
            case GalaxyDynamicElementTooltip.NAME:
               return new GalaxyDynamicElementTooltip(new DynamicElementTooltip());
            case GalaxyUserAdvancedTooltip.NAME:
               return new GalaxyUserAdvancedTooltip(new DynamicElementTooltip());
            case GalaxyBuildingAdvancedTooltip.NAME:
               return new GalaxyBuildingAdvancedTooltip(new DynamicElementTooltip());
            case GalaxyAdvancedQuestToolTip.NAME:
               return new GalaxyAdvancedQuestToolTip(new QuestPanelItemToolTip());
            case GalaxyBuildingIconElementToolTip.NAME:
               return new GalaxyBuildingIconElementToolTip(new IconToolTip());
            default:
               throw Error("Unknown component: " + param1);
         }
      }
   }
}

