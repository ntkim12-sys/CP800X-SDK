.PHONY: clean All Project_Title Project_Build

All: Project_Title Project_Build

Project_Title:
	@echo "----------Building project:[ RF_2G4_ADV_peripheral - BuildSet ]----------"

Project_Build:
	@make -r -f RF_2G4_ADV_peripheral.mk -j 16 -C  ./ 


clean:
	@echo "----------Cleaning project:[ RF_2G4_ADV_peripheral - BuildSet ]----------"

