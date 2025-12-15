package com.goodgamestudios.basic.view.textField.behaviour
{
   import com.goodgamestudios.basic.view.BasicLayoutManager;
   import com.goodgamestudios.textfield.textfield.behaviour.IGGSTextFieldBehaviour;
   
   public class BasicGGSTextFieldMouseOverBehaviour implements IGGSTextFieldBehaviour
   {
      
      public function BasicGGSTextFieldMouseOverBehaviour()
      {
         super();
      }
      
      public function execute(param1:Object = null) : void
      {
         if(BasicLayoutManager.getInstance().customCursor != null)
         {
            BasicLayoutManager.getInstance().customCursor.isEnabled = false;
         }
      }
   }
}

