.PHONY: clean All Project_Title Project_Build

All: Project_Title Project_Build

Project_Title:
	@echo "----------Building project:[ ble_advertising - BuildSet ]----------"

Project_Build:
	@make -r -f ble_advertising.mk -j 12 -C  ./ 


clean:
	@echo "----------Cleaning project:[ ble_advertising - BuildSet ]----------"

