package com.goodgamestudios.textfield.textfield.html
{
   import com.goodgamestudios.textfield.textfield.vo.AbstractTextContentVO;
   import com.goodgamestudios.textfield.textfield.vo.LocalizationVO;
   
   public class HTMLTextVO extends AbstractTextContentVO
   {
      
      public var appendText:Boolean;
      
      public var maxChilds:uint = 1;
      
      public var linkFormats:HTMLLinkFormatsVO;
      
      private var _localizationVOList:Vector.<LocalizationVO>;
      
      public function HTMLTextVO()
      {
         super();
      }
      
      public function get localizationVOList() : Vector.<LocalizationVO>
      {
         return this._localizationVOList;
      }
      
      public function addLocalizationVO(param1:LocalizationVO, param2:Boolean = false) : void
      {
         if(!this._localizationVOList)
         {
            this._localizationVOList = new Vector.<LocalizationVO>();
         }
         this._localizationVOList.push(param1);
         if(param2)
         {
            this.appendText = true;
            propertyChanged.dispatch();
         }
      }
      
      public function get localizationVO() : LocalizationVO
      {
         this._localizationVOList[0].propertyChanged.add(this.onLocalizationVOChanged);
         return this._localizationVOList[0];
      }
      
      private function onLocalizationVOChanged() : void
      {
         propertyChanged.dispatch();
      }
      
      override public function dispose() : void
      {
         var _loc1_:LocalizationVO = null;
         super.dispose();
         for each(_loc1_ in this._localizationVOList)
         {
            _loc1_.propertyChanged.removeAll();
         }
         this._localizationVOList = null;
      }
   }
}

