package com.goodgamestudios.galaxy.world.vo.component.stringComponent
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   
   public class ResourcePackageStringComponent extends StringComponentDecorator
   {
      
      public function ResourcePackageStringComponent(param1:StringComponent)
      {
         super(param1);
      }
      
      public function get nameText() : String
      {
         return textId + "_" + objectName.toLowerCase() + Constants_XML_Ids.PREMIUMSHOP_RESOURCE_PACKAGE_NAME;
      }
      
      public function get infoText() : String
      {
         return textId + "_" + objectName.toLowerCase() + Constants_XML_Ids.PREMIUMSHOP_RESOURCE_PACKAGE_SHORT_INFO;
      }
      
      public function get descriptionText() : String
      {
         return textId + "_" + objectName.toLowerCase() + Constants_XML_Ids.PREMIUMSHOP_RESOURCE_PACKAGE_DESCRIPTION;
      }
      
      public function get className() : String
      {
         return objectType + "_" + objectName + "_" + textId;
      }
   }
}

