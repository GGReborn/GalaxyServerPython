package com.goodgamestudios.galaxy.factories
{
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   
   public class PVEStationNameGenerator
   {
      
      private static var nameGenerator:PVEStationNameGenerator;
      
      private const AMOUNT_OF_NAMEPARTS:int = 30;
      
      public function PVEStationNameGenerator()
      {
         super();
      }
      
      public static function instance() : PVEStationNameGenerator
      {
         if(!nameGenerator)
         {
            nameGenerator = new PVEStationNameGenerator();
         }
         return nameGenerator as PVEStationNameGenerator;
      }
      
      public function getName(param1:int, param2:int) : String
      {
         var _loc4_:int = 0;
         var _loc3_:* = "";
         _loc4_ = Math.max(1,param1 % this.AMOUNT_OF_NAMEPARTS);
         _loc3_ += BasicModel.languageData.getTextById(String(_loc4_ + Constants_XML_Ids.SECTORMAP_COPY_PRENAME_PREFIX));
         _loc4_ = Math.max(1,param2 % this.AMOUNT_OF_NAMEPARTS);
         _loc3_ += BasicModel.languageData.getTextById(String(_loc4_ + Constants_XML_Ids.SECTORMAP_COPY_PRENAME_SUBFIX));
         _loc3_ += " ";
         _loc4_ = Math.max(1,(param1 + param2) % this.AMOUNT_OF_NAMEPARTS);
         _loc3_ += BasicModel.languageData.getTextById(String(_loc4_ + Constants_XML_Ids.SECTORMAP_COPY_SURNAME_PREFIX));
         _loc4_ = Math.max(1,param1 * param2 % this.AMOUNT_OF_NAMEPARTS);
         return _loc3_ + BasicModel.languageData.getTextById(String(_loc4_ + Constants_XML_Ids.SECTORMAP_COPY_SURNAME_SUBFIX));
      }
   }
}

