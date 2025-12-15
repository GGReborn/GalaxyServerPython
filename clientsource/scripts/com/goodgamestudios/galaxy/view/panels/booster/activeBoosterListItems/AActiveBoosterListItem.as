package com.goodgamestudios.galaxy.view.panels.booster.activeBoosterListItems
{
   import com.goodgamestudios.basic.view.BasicCustomCursor;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.booster.ActiveBoosterContentVO;
   import com.goodgamestudios.galaxy.model.components.globalinventory.elements.ContentVO;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.panels.premiumshop.GalaxyPremiumShopPanel;
   import com.goodgamestudios.galaxy.view.panels.premiumshop.properties.GalaxyPremiumShopPanelProperties;
   import com.goodgamestudios.galaxy.view.scrollList.IItemRender;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyDynamicElementTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFull;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementHeader;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyDynamicElementTooltipProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.DurationComponent;
   import com.goodgamestudios.galaxy.world.vo.component.boostcomponent.BoostComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.BoosterStringComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.utils.getDefinitionByName;
   
   public class AActiveBoosterListItem implements IItemRender
   {
      
      public static const MAX_HEIGHT:Number = 16;
      
      protected var boosterVO:GalaxyWorldObjectVO;
      
      protected var disp:DisplayObject;
      
      protected var parent:DisplayObjectContainer;
      
      public function AActiveBoosterListItem()
      {
         super();
      }
      
      public function addDisp(param1:DisplayObject, param2:DisplayObjectContainer) : void
      {
         this.disp = param1;
         this.parent = param2;
         this.parent.addChild(param1);
         this.disp.addEventListener(MouseEvent.ROLL_OVER,this.onRollOver);
         this.disp.addEventListener(MouseEvent.ROLL_OUT,this.onRollOut);
         this.disp.addEventListener(MouseEvent.CLICK,this.onClickItem);
         this.activeBoosterListItem.mouseChildren = false;
         this.hideOverDisp();
      }
      
      public function createDisp() : DisplayObject
      {
         return new DisplayObject();
      }
      
      protected function onRollOver(param1:MouseEvent) : void
      {
         var _loc4_:BaseDefinitionComponent = null;
         var _loc7_:GalaxyWorldObjectVO = null;
         var _loc8_:BoostComponent = null;
         var _loc9_:DurationComponent = null;
         this.showOverDisp();
         var _loc2_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc2_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
         _loc2_.cursorStyle = BasicCustomCursor.CURSOR_HAND;
         var _loc3_:Vector.<IDynamicToolTipElement> = new Vector.<IDynamicToolTipElement>();
         _loc4_ = this.boosterVO.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         _loc3_.push(new DynamicToolTipElementHeader(_loc4_.baseID + Constants_XML_Ids.PREMIUM_BONUS_NAME,null,true));
         var _loc5_:Vector.<GalaxyWorldObjectVO> = GalaxyModel.playerBooster.listOfBoostersFromSameBooster(this.boosterVO);
         var _loc6_:int = 0;
         for each(_loc7_ in _loc5_)
         {
            _loc8_ = _loc7_.getComponent(BoostComponent.TYPE) as BoostComponent;
            _loc9_ = _loc7_.getComponent(DurationComponent.TYPE) as DurationComponent;
            _loc4_ = _loc7_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
            _loc3_.push(new DynamicToolTipElementFull(_loc4_.baseID + Constants_XML_Ids.PREMIUM_BONUS_SHORT_INFO,[_loc8_.boostValue],_loc9_.remainingDurationStringToolTipTime));
            _loc6_ += _loc8_.boostValue;
         }
         _loc3_.push(new DynamicToolTipElementFull(Constants_XML_Ids.WINDOW_TT_INFORMATION_TOTAL_VALUE,null,_loc6_.toString() + "%"));
         _loc2_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc3_);
         GalaxyLayoutManager.getInstance().tooltipManager.showAdvancedTooltip(_loc2_,this.disp);
      }
      
      private function showOverDisp() : void
      {
         this.activeBoosterListItem.overDisp.visible = true;
      }
      
      protected function createToolTipIconBG() : MovieClip
      {
         return new MovieClip();
      }
      
      protected function onRollOut(param1:MouseEvent) : void
      {
         this.hideOverDisp();
         GalaxyLayoutManager.getInstance().tooltipManager.hideAdvancedTooltip();
      }
      
      private function hideOverDisp() : void
      {
         this.activeBoosterListItem.overDisp.visible = false;
      }
      
      protected function onClickItem(param1:MouseEvent) : void
      {
         GalaxyLayoutManager.getInstance().showPanel(GalaxyPremiumShopPanel.NAME,new GalaxyPremiumShopPanelProperties(Constants_Basic.PREMIUM_BOOSTER,this.getToPremiumShopReselecWodId()));
      }
      
      protected function getToPremiumShopReselecWodId() : int
      {
         return 0;
      }
      
      public function set content(param1:ContentVO) : void
      {
         this.boosterVO = (param1 as ActiveBoosterContentVO).boosterVO;
         var _loc2_:BoostComponent = this.boosterVO.getComponent(BoostComponent.TYPE) as BoostComponent;
         this.textFieldManager.saveAndSetText(this.activeBoosterListItem.txt_value,Constants_XML_Ids.VALUES_ADD_PERCENT_VALUE,[_loc2_.boostValue]);
         var _loc3_:DurationComponent = this.boosterVO.getComponent(DurationComponent.TYPE) as DurationComponent;
         _loc3_.durationComponentTimerChangedSignal.add(this.onChangeBoosterTime);
         var _loc4_:BoosterStringComponent = this.boosterVO.getComponent(StringComponent.TYPE) as BoosterStringComponent;
         ((this.activeBoosterListItem as MovieClip).icon.typeHolder as emptyMC).replaceIcon(getDefinitionByName(_loc4_.simpleIconClassName) as Class);
      }
      
      private function onChangeBoosterTime(param1:String) : void
      {
         this.textFieldManager.setText(this.activeBoosterListItem.txt_time,param1);
      }
      
      public function get y() : Number
      {
         return this.disp.y;
      }
      
      public function get x() : Number
      {
         return this.disp.x;
      }
      
      public function set x(param1:Number) : void
      {
         this.disp.x = param1;
      }
      
      public function set y(param1:Number) : void
      {
         this.disp.y = param1;
      }
      
      public function set width(param1:Number) : void
      {
         this.disp.width = param1;
      }
      
      public function set height(param1:Number) : void
      {
         this.disp.height = param1;
      }
      
      public function get width() : Number
      {
         return this.disp.width;
      }
      
      public function get height() : Number
      {
         return MAX_HEIGHT;
      }
      
      public function destroy() : void
      {
         var _loc1_:DurationComponent = null;
         if(this.disp)
         {
            if(Boolean(this.parent) && this.parent.contains(this.disp))
            {
               this.parent.removeChild(this.disp);
            }
            this.disp.removeEventListener(MouseEvent.ROLL_OVER,this.onRollOver);
            this.disp.removeEventListener(MouseEvent.ROLL_OUT,this.onRollOut);
            this.disp.removeEventListener(MouseEvent.CLICK,this.onClickItem);
         }
         this.disp = null;
         this.parent = null;
         if(this.boosterVO)
         {
            _loc1_ = this.boosterVO.getComponent(DurationComponent.TYPE) as DurationComponent;
            if(_loc1_)
            {
               _loc1_.durationComponentTimerChangedSignal.remove(this.onChangeBoosterTime);
            }
            this.boosterVO = null;
         }
      }
      
      public function get activeBoosterListItem() : MovieClip
      {
         return this.disp as MovieClip;
      }
      
      protected function get textFieldManager() : GoodgameTextFieldManager
      {
         return GoodgameTextFieldManager.getInstance() as GoodgameTextFieldManager;
      }
   }
}

