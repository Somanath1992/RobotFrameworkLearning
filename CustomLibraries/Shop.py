from robot.api.deco import library, keyword
from robot.libraries.BuiltIn import BuiltIn


@library
class Shop:

    def __init__(self):
            # self.selLib = BuiltIn().get_library_instance("SeleniumLibrary")
        pass

    @keyword
    def add_items_to_cart_and_checkout(self, productsList):
        self.selLib = BuiltIn().get_library_instance("SeleniumLibrary")
        i = 1
        productsTitles = self.selLib.get_webelements("xpath=//h4[@class='card-title']")
        for productTitle in productsTitles:
            if productTitle.text in productsList:
                self.selLib.click_button(f"xpath=(//div[@class='card-footer'])[ {i} ]/button")
            i += 1
        self.selLib.scroll_element_into_view("css:a.btn-primary")
        self.selLib.click_element("xpath=//a[@class='nav-link btn btn-primary']")
