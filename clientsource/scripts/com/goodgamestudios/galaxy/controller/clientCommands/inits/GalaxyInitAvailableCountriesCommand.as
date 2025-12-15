package com.goodgamestudios.galaxy.controller.clientCommands.inits
{
   import com.goodgamestudios.basic.controller.clientCommands.BasicClientCommand;
   import com.goodgamestudios.language.countries.GGSCountryCodes;
   import com.goodgamestudios.language.countryMapper.GGSCountryController;
   
   public class GalaxyInitAvailableCountriesCommand extends BasicClientCommand
   {
      
      public function GalaxyInitAvailableCountriesCommand()
      {
         super();
      }
      
      override public function execute(param1:Object = null) : void
      {
         var _loc2_:Vector.<String> = new Vector.<String>();
         _loc2_.push(GGSCountryCodes.UK);
         _loc2_.push(GGSCountryCodes.GERMANY);
         _loc2_.push(GGSCountryCodes.USA);
         _loc2_.push(GGSCountryCodes.ITALY);
         _loc2_.push(GGSCountryCodes.SPAIN);
         _loc2_.push(GGSCountryCodes.RUSSIA);
         _loc2_.push(GGSCountryCodes.FRANCE);
         GGSCountryController.instance.initActiveCountries(_loc2_);
      }
   }
}

