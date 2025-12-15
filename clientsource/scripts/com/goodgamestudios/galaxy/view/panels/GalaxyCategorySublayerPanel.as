package com.goodgamestudios.galaxy.view.panels
{
   import com.goodgamestudios.utils.DictionaryUtil;
   import flash.display.DisplayObject;
   import flash.utils.Dictionary;
   
   public class GalaxyCategorySublayerPanel extends GalaxySublayerPanel
   {
      
      protected var _subLayer:Dictionary;
      
      protected var _currentCategory:String;
      
      protected var _currentSublayer:GalaxyCategorySubLayer;
      
      public function GalaxyCategorySublayerPanel(param1:DisplayObject)
      {
         super(param1);
      }
      
      protected function changeCategory(param1:String) : void
      {
         this._currentCategory = param1;
         if(this._currentSublayer)
         {
            this._currentSublayer.hide();
         }
      }
      
      protected function showSublayer(param1:GalaxyCategorySubLayer, param2:Object) : void
      {
         param1.setParams(param2);
         param1.show();
         this._currentSublayer = param1;
      }
      
      override protected function hideAllSublayer() : void
      {
         var _loc2_:GalaxyCategorySubLayer = null;
         var _loc1_:Array = DictionaryUtil.getValues(this._subLayer);
         for each(_loc2_ in _loc1_)
         {
            _loc2_.hide();
         }
         super.hideAllSublayer();
      }
   }
}

