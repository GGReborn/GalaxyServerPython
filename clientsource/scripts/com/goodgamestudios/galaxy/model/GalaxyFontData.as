package com.goodgamestudios.galaxy.model
{
   import com.goodgamestudios.basic.model.components.BasicFontData;
   import com.goodgamestudios.textfield.RuntimeLoadedFontConfigVO;
   
   public class GalaxyFontData extends BasicFontData
   {
      
      public function GalaxyFontData()
      {
         super();
      }
      
      override protected function initializeRuntimeLoadedFontConfigurations() : void
      {
         _runtimeLoadedFontsConfigurations = new Vector.<RuntimeLoadedFontConfigVO>();
      }
   }
}

