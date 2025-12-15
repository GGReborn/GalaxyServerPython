package com.goodgamestudios.galaxy.view.panels.outerspace.components
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.StationListType;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.components.GalaxyRadioGroupComponent;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   import com.goodgamestudios.signal.IntSignal;
   import com.goodgamestudios.signal.StringSignal;
   import com.goodgamestudios.stringhelper.TextValide;
   import flash.display.DisplayObject;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextFieldType;
   import flash.ui.Keyboard;
   
   public class GalaxyOuterSpaceListFilterComponent extends GalaxyFlashUIComponent
   {
      
      private var listRadioGroup:GalaxyRadioGroupComponent;
      
      public var listRequestSignal:IntSignal = new IntSignal();
      
      public var researchRequest:StringSignal = new StringSignal();
      
      private var defaultNameString:String;
      
      public function GalaxyOuterSpaceListFilterComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override public function show() : void
      {
         textfieldManager.saveAndSetText(this.component.radio_rivals.txt_label,Constants_XML_Ids.SECTORMAP_COPY_LIST_RIVALS);
         textfieldManager.saveAndSetText(this.component.radio_pve.txt_label,Constants_XML_Ids.SECTORMAP_COPY_LIST_PVE);
         textfieldManager.saveAndSetText(this.component.radio_random.txt_label,Constants_XML_Ids.SECTORMAP_COPY_LIST_RANDOM);
         textfieldManager.saveAndSetText(this.component.txt_input_search,Constants_XML_Ids.SECTORMAP_COPY_SEARCH_USER);
         this.defaultNameString = this.component.txt_input_search.text;
         super.show();
      }
      
      override protected function init() : void
      {
         this.listRadioGroup = new GalaxyRadioGroupComponent();
         this.listRadioGroup.addRadio(this.component.radio_random,StationListType.RANDOM);
         this.listRadioGroup.addRadio(this.component.radio_pve,StationListType.PVE);
         this.listRadioGroup.addRadio(this.component.radio_rivals,StationListType.RIVALS);
         this.listRadioGroup.selectedIndex = 0;
         this.component.btn_search.toolTipText = GenericTextIds.BUTTON_SEARCH;
         textfieldManager.saveAndSetText(this.component.txt_title_filter,Constants_XML_Ids.SECTORMAP_COPY_LIST_FILTER);
         this.component.txt_input_search.type = TextFieldType.INPUT;
         this.component.txt_input_search.selectable = true;
         super.init();
      }
      
      override public function addEventsOnInit() : void
      {
         this.listRadioGroup.selectionChangedSignal.add(this.onChangeSelection);
         super.addEventsOnInit();
      }
      
      override public function removeEventsOnDestroy() : void
      {
         this.listRadioGroup.selectionChangedSignal.remove(this.onChangeSelection);
         super.removeEventsOnDestroy();
      }
      
      public function deselectAll() : void
      {
         this.listRadioGroup.deselectAll();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.component.btn_search:
               this.onPlayerSearch();
               break;
            case this.component.txt_input_search:
               if(this.component.txt_input_search.text == this.defaultNameString)
               {
                  this.component.txt_input_search.text = "";
               }
         }
      }
      
      override protected function onKeyUp(param1:KeyboardEvent) : void
      {
         super.onKeyUp(param1);
         if(param1.keyCode == Keyboard.ENTER && param1.target == this.component.txt_input_search)
         {
            this.onPlayerSearch();
         }
      }
      
      private function onPlayerSearch() : void
      {
         var _loc1_:String = this.component.txt_input_search.text;
         if(!TextValide.isSmartFoxValide(_loc1_) || _loc1_ == this.defaultNameString)
         {
            layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_WARNING,GenericTextIds.REGISTER_NAMENOTVALID));
            return;
         }
         textfieldManager.saveAndSetText(this.component.txt_input_search,Constants_XML_Ids.SECTORMAP_COPY_SEARCH_USER);
         this.defaultNameString = this.component.txt_input_search.text;
         this.researchRequest.signal(_loc1_);
      }
      
      private function onChangeSelection(param1:int) : void
      {
         var _loc2_:int = this.listRadioGroup.getParamById(param1) as int;
         this.listRequestSignal.signal(_loc2_);
      }
      
      public function selectIndex(param1:int) : void
      {
         this.listRadioGroup.selectedIndex = param1;
      }
      
      public function get component() : OuterSpaceFilterComponent
      {
         return disp as OuterSpaceFilterComponent;
      }
   }
}

