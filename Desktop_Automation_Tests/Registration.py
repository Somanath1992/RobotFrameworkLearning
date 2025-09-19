from robot.api.deco import library, keyword
from robot.libraries.BuiltIn import BuiltIn
from time import sleep

@library
class Registration:
    def __init__(self):
        #self.flaLib=BuiltIn().get_library_instance("FlaUILibrary")
        pass

    @keyword
    def select_country(self, countryName):
        self.flaLib = BuiltIn().get_library_instance("FlaUILibrary")
        self.flaLib.set_text_to_textbox("//ComboBox[@AutomationId='InCountry']",countryName)
        countryNames = self.flaLib.get_all_texts_from_combobox("//ComboBox[@AutomationId='InCountry']")
        for country in countryNames:
                self.flaLib.click("//ComboBox[@AutomationId='InCountry']//Button[@Name='Open']")
                if country.strip() == countryName.strip():
                    locator = f"//ListItem[@Name='{countryName}']"
                    self.flaLib.click(locator)
                    break

    @keyword
    def select_country_direct_click(self, countryName):
        self.flaLib = BuiltIn().get_library_instance("FlaUILibrary")
        self.flaLib.set_text_to_textbox("//ComboBox[@AutomationId='InCountry']", countryName)
        self.flaLib.click("//ComboBox[@AutomationId='InCountry']//Button[@Name='Open']")
        locator = f"//ListItem[@Name='{countryName}']"
        self.flaLib.click(locator)


