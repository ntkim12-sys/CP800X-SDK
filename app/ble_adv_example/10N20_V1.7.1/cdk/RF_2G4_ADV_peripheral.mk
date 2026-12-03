##
## Auto Generated makefile by CDK
## Do not modify this file, and any manual changes will be erased!!!   
##
## BuildSet
ProjectName            :=RF_2G4_ADV_peripheral
ConfigurationName      :=BuildSet
WorkspacePath          :=./
ProjectPath            :=./
IntermediateDirectory  :=Obj
OutDir                 :=$(IntermediateDirectory)
User                   :=ntkim
Date                   :=01/12/2026
CDKPath                :=../../../../../../../../C-Sky/CDK
ToolchainPath          :=D:/C-Sky/CDKRepo/Toolchain/XTGccElfNewlib/V3.4.0/R/
LinkerName             :=riscv64-unknown-elf-gcc
LinkerNameoption       :=
SIZE                   :=riscv64-unknown-elf-size
READELF                :=riscv64-unknown-elf-readelf
CHECKSUM               :=crc32
SharedObjectLinkerName :=
ObjectSuffix           :=.o
DependSuffix           :=.d
PreprocessSuffix       :=.i
DisassemSuffix         :=.asm
IHexSuffix             :=.ihex
BinSuffix              :=.bin
ExeSuffix              :=.elf
LibSuffix              :=.a
DebugSwitch            :=-g 
IncludeSwitch          :=-I
LibrarySwitch          :=-l
OutputSwitch           :=-o 
ElfInfoSwitch          :=-hlS
LibraryPathSwitch      :=-L
PreprocessorSwitch     :=-D
UnPreprocessorSwitch   :=-U
SourceSwitch           :=-c 
ObjdumpSwitch          :=-S
ObjcopySwitch          :=-O ihex
ObjcopyBinSwitch       :=-O binary
OutputFile             :=10N20_V171
ObjectSwitch           :=-o 
ArchiveOutputSwitch    := 
PreprocessOnlySwitch   :=-E
PreprocessOnlyDisableLineSwitch   :=-P
ObjectsFileList        :=$(IntermediateDirectory)/RF_2G4_ADV_peripheral.txt
MakeDirCommand         :=mkdir
LinkOptions            := -mcpu=e902m  -nostartfiles -Wl,--gc-sections -T"$(ProjectPath)/e902_10n20.ld" -pipe 
LinkOtherFlagsOption   :=--specs=nano.specs -Os -Wl,-Map=$(ProjectPath)/Lst/$(OutputFile).map 
IncludePackagePath     :=
IncludeCPath           := $(IncludeSwitch). $(IncludeSwitch).. $(IncludeSwitch)../../../../components/ble/app $(IncludeSwitch)../../../../components/ble/ota_service $(IncludeSwitch)../../../../components/ble/service $(IncludeSwitch)../../../../components/driver $(IncludeSwitch)../../../../components/header $(IncludeSwitch)../../../../components/libraries $(IncludeSwitch)../../../../components/libraries/24g $(IncludeSwitch)../../../../components/libraries/ble $(IncludeSwitch)../../../../components/misc $(IncludeSwitch)../../../../modules/hal_clock $(IncludeSwitch)../../../components/ble/app $(IncludeSwitch)../../../components/ble/ota_service $(IncludeSwitch)../../../components/ble/service $(IncludeSwitch)../../../components/ble/v0/utils $(IncludeSwitch)../../../components/core/cp8000 $(IncludeSwitch)../../../components/core/riscv/E902 $(IncludeSwitch)../../../components/core/riscv/E902/cp8000 $(IncludeSwitch)../../../components/core/riscv/E902/t1001 $(IncludeSwitch)../../../components/core/t1001 $(IncludeSwitch)../../../components/driver $(IncludeSwitch)../../../components/header $(IncludeSwitch)../../../components/libraries $(IncludeSwitch)../../../components/libraries/24g $(IncludeSwitch)../../../components/libraries/ble $(IncludeSwitch)../../../components/misc $(IncludeSwitch)../../../modules/ble_viot $(IncludeSwitch)../../../modules/hal_adv $(IncludeSwitch)../../../modules/hal_clock $(IncludeSwitch)../../../modules/hal_sleep $(IncludeSwitch)modules/hal_adv $(IncludeSwitch)modules/hal_clock $(IncludeSwitch)modules/hal_gpio $(IncludeSwitch)modules/hal_sleep $(IncludeSwitch)modules/hal_timer  
IncludeAPath           := $(IncludeSwitch)../../../../../../../../C-Sky/CDK/CSKY/csi/csi_core/csi_cdk/ $(IncludeSwitch)../../../../../../../../C-Sky/CDK/CSKY/csi/csi_core/include/ $(IncludeSwitch)../../../../../../../../C-Sky/CDK/CSKY/csi/csi_driver/include/ $(IncludeSwitch). $(IncludeSwitch)../../../../components/ble/app $(IncludeSwitch)../../../../components/ble/ota_service $(IncludeSwitch)../../../../components/ble/service $(IncludeSwitch)../../../../components/driver $(IncludeSwitch)../../../../components/header $(IncludeSwitch)../../../../components/libraries $(IncludeSwitch)../../../../components/libraries/24g $(IncludeSwitch)../../../../components/libraries/ble $(IncludeSwitch)../../../../components/misc $(IncludeSwitch)../../../../modules/hal_clock $(IncludeSwitch)../../../components/ble/app $(IncludeSwitch)../../../components/ble/ota_service $(IncludeSwitch)../../../components/ble/service $(IncludeSwitch)../../../components/ble/v0/utils $(IncludeSwitch)../../../components/core/cp8000 $(IncludeSwitch)../../../components/core/riscv/E902 $(IncludeSwitch)../../../components/core/riscv/E902/cp8000 $(IncludeSwitch)../../../components/core/riscv/E902/t1001 $(IncludeSwitch)../../../components/core/t1001 $(IncludeSwitch)../../../components/driver $(IncludeSwitch)../../../components/header $(IncludeSwitch)../../../components/libraries $(IncludeSwitch)../../../components/libraries/24g $(IncludeSwitch)../../../components/libraries/ble $(IncludeSwitch)../../../components/misc $(IncludeSwitch)../../../modules/hal_clock  
Libs                   :=
ArLibs                 := 
PackagesLibPath        :=
LibPath                := $(PackagesLibPath) 

##
## Common variables
## AR, CXX, CC, AS, CXXFLAGS and CFLAGS can be overriden using an environment variables
##
AR       :=riscv64-unknown-elf-ar rcu
CXX      :=riscv64-unknown-elf-g++
CC       :=riscv64-unknown-elf-gcc
AS       :=riscv64-unknown-elf-gcc
OBJDUMP  :=riscv64-unknown-elf-objdump
OBJCOPY  :=riscv64-unknown-elf-objcopy
CXXFLAGS :=-mcpu=e902m   $(PreprocessorSwitch)BOOT_OTP=0  -Os  -g  -Wall -ffunction-sections -fdata-sections -flto -pipe 
CFLAGS   :=-mcpu=e902m   $(PreprocessorSwitch)BOOT_OTP=0  -Os  -g  -Wall -ffunction-sections -fdata-sections -flto -pipe 
ASFLAGS  :=-mcpu=e902m  -Wa,--gstabs -ffunction-sections -fdata-sections -flto -pipe 
PreprocessFlags  :=-mcpu=e902m   $(PreprocessorSwitch)BOOT_OTP=0  -Os  -g  -Wall -ffunction-sections -fdata-sections -flto -pipe 


Objects0=$(IntermediateDirectory)/10N20_V1.7.1_main$(ObjectSuffix) $(IntermediateDirectory)/10N20_V1.7.1_app_isr$(ObjectSuffix) $(IntermediateDirectory)/10N20_V1.7.1_settings$(ObjectSuffix) $(IntermediateDirectory)/10N20_V1.7.1_lamp$(ObjectSuffix) $(IntermediateDirectory)/10N20_V1.7.1_remote$(ObjectSuffix) $(IntermediateDirectory)/10N20_V1.7.1_group$(ObjectSuffix) $(IntermediateDirectory)/10N20_V1.7.1_chase$(ObjectSuffix) $(IntermediateDirectory)/10N20_V1.7.1_detect$(ObjectSuffix) $(IntermediateDirectory)/10N20_V1.7.1_ble_auth$(ObjectSuffix) $(IntermediateDirectory)/10N20_V1.7.1_ble_app$(ObjectSuffix) \
	$(IntermediateDirectory)/dev_radar$(ObjectSuffix) $(IntermediateDirectory)/dev_at10$(ObjectSuffix) $(IntermediateDirectory)/dev_iic$(ObjectSuffix) $(IntermediateDirectory)/dev_light$(ObjectSuffix) $(IntermediateDirectory)/dev_ls$(ObjectSuffix) $(IntermediateDirectory)/dev_wdt$(ObjectSuffix) $(IntermediateDirectory)/ir_receiver$(ObjectSuffix) $(IntermediateDirectory)/driver_driver_clkcal$(ObjectSuffix) $(IntermediateDirectory)/driver_driver_flash$(ObjectSuffix) $(IntermediateDirectory)/driver_driver_gpadc$(ObjectSuffix) \
	$(IntermediateDirectory)/driver_driver_gpio$(ObjectSuffix) $(IntermediateDirectory)/driver_driver_iic$(ObjectSuffix) $(IntermediateDirectory)/driver_driver_ledc$(ObjectSuffix) $(IntermediateDirectory)/driver_driver_spim$(ObjectSuffix) $(IntermediateDirectory)/driver_driver_spis$(ObjectSuffix) $(IntermediateDirectory)/driver_driver_sys$(ObjectSuffix) $(IntermediateDirectory)/driver_driver_timer$(ObjectSuffix) $(IntermediateDirectory)/driver_driver_uart$(ObjectSuffix) $(IntermediateDirectory)/driver_driver_wdt$(ObjectSuffix) $(IntermediateDirectory)/misc_log_dbg$(ObjectSuffix) \
	$(IntermediateDirectory)/hal_clock_hal_clock$(ObjectSuffix) 



Objects=$(Objects0) 

##
## Main Build Targets 
##
.PHONY: all
all: $(IntermediateDirectory)/$(OutputFile)

$(IntermediateDirectory)/$(OutputFile):  $(Objects) Always_Link 
	$(LinkerName) $(OutputSwitch) $(IntermediateDirectory)/$(OutputFile)$(ExeSuffix) $(LinkerNameoption) -Wl,-Map=$(ProjectPath)/Lst/$(OutputFile).map  @$(ObjectsFileList) $(LibraryPathSwitch)D:/Firmware/Sensor/10N20/SDK_CP800X/components/libraries $(LibraryPathSwitch)D:/Firmware/Sensor/10N20/SDK_CP800X/components/libraries/24g $(LibraryPathSwitch)D:/Firmware/Sensor/10N20/SDK_CP800X/components/libraries/24g  -Wl,--whole-archive $(LibrarySwitch)startlib  $(LibrarySwitch)2g4_base  $(LibrarySwitch)rf2g4   -Wl,--no-whole-archive  $(LinkOptions) $(LibPath) $(Libs) $(LinkOtherFlagsOption)
	-@mv $(ProjectPath)/Lst/$(OutputFile).map $(ProjectPath)/Lst/$(OutputFile).temp && $(READELF) $(ElfInfoSwitch) $(ProjectPath)/Obj/$(OutputFile)$(ExeSuffix) > $(ProjectPath)/Lst/$(OutputFile).map && echo ====================================================================== >> $(ProjectPath)/Lst/$(OutputFile).map && cat $(ProjectPath)/Lst/$(OutputFile).temp >> $(ProjectPath)/Lst/$(OutputFile).map && rm -rf $(ProjectPath)/Lst/$(OutputFile).temp
	$(OBJCOPY) $(ObjcopySwitch) $(ProjectPath)/$(IntermediateDirectory)/$(OutputFile)$(ExeSuffix)  $(ProjectPath)/Obj/$(OutputFile)$(IHexSuffix) 
	$(OBJDUMP) $(ObjdumpSwitch) $(ProjectPath)/$(IntermediateDirectory)/$(OutputFile)$(ExeSuffix)  > $(ProjectPath)/Lst/$(OutputFile)$(DisassemSuffix) 
	@echo size of target:
	@$(SIZE) $(ProjectPath)$(IntermediateDirectory)/$(OutputFile)$(ExeSuffix) 
	@echo -n checksum value of target:  
	@$(CHECKSUM) $(ProjectPath)/$(IntermediateDirectory)/$(OutputFile)$(ExeSuffix) 
	@RF_2G4_ADV_peripheral.modify.bat $(IntermediateDirectory) $(OutputFile)$(ExeSuffix) 

Always_Link:


##
## Objects
##
$(IntermediateDirectory)/10N20_V1.7.1_main$(ObjectSuffix): ../main.c  
	$(CC) $(SourceSwitch) ../main.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/10N20_V1.7.1_main$(ObjectSuffix) -MF$(IntermediateDirectory)/10N20_V1.7.1_main$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/10N20_V1.7.1_main$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/10N20_V1.7.1_main$(PreprocessSuffix): ../main.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/10N20_V1.7.1_main$(PreprocessSuffix) ../main.c

$(IntermediateDirectory)/10N20_V1.7.1_app_isr$(ObjectSuffix): ../app_isr.c  
	$(CC) $(SourceSwitch) ../app_isr.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/10N20_V1.7.1_app_isr$(ObjectSuffix) -MF$(IntermediateDirectory)/10N20_V1.7.1_app_isr$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/10N20_V1.7.1_app_isr$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/10N20_V1.7.1_app_isr$(PreprocessSuffix): ../app_isr.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/10N20_V1.7.1_app_isr$(PreprocessSuffix) ../app_isr.c

$(IntermediateDirectory)/10N20_V1.7.1_settings$(ObjectSuffix): ../settings.c  
	$(CC) $(SourceSwitch) ../settings.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/10N20_V1.7.1_settings$(ObjectSuffix) -MF$(IntermediateDirectory)/10N20_V1.7.1_settings$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/10N20_V1.7.1_settings$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/10N20_V1.7.1_settings$(PreprocessSuffix): ../settings.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/10N20_V1.7.1_settings$(PreprocessSuffix) ../settings.c

$(IntermediateDirectory)/10N20_V1.7.1_lamp$(ObjectSuffix): ../lamp.c  
	$(CC) $(SourceSwitch) ../lamp.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/10N20_V1.7.1_lamp$(ObjectSuffix) -MF$(IntermediateDirectory)/10N20_V1.7.1_lamp$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/10N20_V1.7.1_lamp$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/10N20_V1.7.1_lamp$(PreprocessSuffix): ../lamp.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/10N20_V1.7.1_lamp$(PreprocessSuffix) ../lamp.c

$(IntermediateDirectory)/10N20_V1.7.1_remote$(ObjectSuffix): ../remote.c  
	$(CC) $(SourceSwitch) ../remote.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/10N20_V1.7.1_remote$(ObjectSuffix) -MF$(IntermediateDirectory)/10N20_V1.7.1_remote$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/10N20_V1.7.1_remote$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/10N20_V1.7.1_remote$(PreprocessSuffix): ../remote.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/10N20_V1.7.1_remote$(PreprocessSuffix) ../remote.c

$(IntermediateDirectory)/10N20_V1.7.1_group$(ObjectSuffix): ../group.c  
	$(CC) $(SourceSwitch) ../group.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/10N20_V1.7.1_group$(ObjectSuffix) -MF$(IntermediateDirectory)/10N20_V1.7.1_group$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/10N20_V1.7.1_group$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/10N20_V1.7.1_group$(PreprocessSuffix): ../group.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/10N20_V1.7.1_group$(PreprocessSuffix) ../group.c

$(IntermediateDirectory)/10N20_V1.7.1_chase$(ObjectSuffix): ../chase.c  
	$(CC) $(SourceSwitch) ../chase.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/10N20_V1.7.1_chase$(ObjectSuffix) -MF$(IntermediateDirectory)/10N20_V1.7.1_chase$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/10N20_V1.7.1_chase$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/10N20_V1.7.1_chase$(PreprocessSuffix): ../chase.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/10N20_V1.7.1_chase$(PreprocessSuffix) ../chase.c

$(IntermediateDirectory)/10N20_V1.7.1_detect$(ObjectSuffix): ../detect.c  
	$(CC) $(SourceSwitch) ../detect.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/10N20_V1.7.1_detect$(ObjectSuffix) -MF$(IntermediateDirectory)/10N20_V1.7.1_detect$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/10N20_V1.7.1_detect$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/10N20_V1.7.1_detect$(PreprocessSuffix): ../detect.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/10N20_V1.7.1_detect$(PreprocessSuffix) ../detect.c

$(IntermediateDirectory)/10N20_V1.7.1_ble_auth$(ObjectSuffix): ../ble_auth.c  
	$(CC) $(SourceSwitch) ../ble_auth.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/10N20_V1.7.1_ble_auth$(ObjectSuffix) -MF$(IntermediateDirectory)/10N20_V1.7.1_ble_auth$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/10N20_V1.7.1_ble_auth$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/10N20_V1.7.1_ble_auth$(PreprocessSuffix): ../ble_auth.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/10N20_V1.7.1_ble_auth$(PreprocessSuffix) ../ble_auth.c

$(IntermediateDirectory)/10N20_V1.7.1_ble_app$(ObjectSuffix): ../ble_app.c  
	$(CC) $(SourceSwitch) ../ble_app.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/10N20_V1.7.1_ble_app$(ObjectSuffix) -MF$(IntermediateDirectory)/10N20_V1.7.1_ble_app$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/10N20_V1.7.1_ble_app$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/10N20_V1.7.1_ble_app$(PreprocessSuffix): ../ble_app.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/10N20_V1.7.1_ble_app$(PreprocessSuffix) ../ble_app.c

$(IntermediateDirectory)/dev_radar$(ObjectSuffix): dev_radar.c  
	$(CC) $(SourceSwitch) dev_radar.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/dev_radar$(ObjectSuffix) -MF$(IntermediateDirectory)/dev_radar$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/dev_radar$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/dev_radar$(PreprocessSuffix): dev_radar.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/dev_radar$(PreprocessSuffix) dev_radar.c

$(IntermediateDirectory)/dev_at10$(ObjectSuffix): dev_at10.c  
	$(CC) $(SourceSwitch) dev_at10.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/dev_at10$(ObjectSuffix) -MF$(IntermediateDirectory)/dev_at10$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/dev_at10$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/dev_at10$(PreprocessSuffix): dev_at10.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/dev_at10$(PreprocessSuffix) dev_at10.c

$(IntermediateDirectory)/dev_iic$(ObjectSuffix): dev_iic.c  
	$(CC) $(SourceSwitch) dev_iic.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/dev_iic$(ObjectSuffix) -MF$(IntermediateDirectory)/dev_iic$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/dev_iic$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/dev_iic$(PreprocessSuffix): dev_iic.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/dev_iic$(PreprocessSuffix) dev_iic.c

$(IntermediateDirectory)/dev_light$(ObjectSuffix): dev_light.c  
	$(CC) $(SourceSwitch) dev_light.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/dev_light$(ObjectSuffix) -MF$(IntermediateDirectory)/dev_light$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/dev_light$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/dev_light$(PreprocessSuffix): dev_light.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/dev_light$(PreprocessSuffix) dev_light.c

$(IntermediateDirectory)/dev_ls$(ObjectSuffix): dev_ls.c  
	$(CC) $(SourceSwitch) dev_ls.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/dev_ls$(ObjectSuffix) -MF$(IntermediateDirectory)/dev_ls$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/dev_ls$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/dev_ls$(PreprocessSuffix): dev_ls.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/dev_ls$(PreprocessSuffix) dev_ls.c

$(IntermediateDirectory)/dev_wdt$(ObjectSuffix): dev_wdt.c  
	$(CC) $(SourceSwitch) dev_wdt.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/dev_wdt$(ObjectSuffix) -MF$(IntermediateDirectory)/dev_wdt$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/dev_wdt$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/dev_wdt$(PreprocessSuffix): dev_wdt.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/dev_wdt$(PreprocessSuffix) dev_wdt.c

$(IntermediateDirectory)/ir_receiver$(ObjectSuffix): ir_receiver.c  
	$(CC) $(SourceSwitch) ir_receiver.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/ir_receiver$(ObjectSuffix) -MF$(IntermediateDirectory)/ir_receiver$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/ir_receiver$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/ir_receiver$(PreprocessSuffix): ir_receiver.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/ir_receiver$(PreprocessSuffix) ir_receiver.c

$(IntermediateDirectory)/driver_driver_clkcal$(ObjectSuffix): ../../../../components/driver/driver_clkcal.c  
	$(CC) $(SourceSwitch) ../../../../components/driver/driver_clkcal.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/driver_driver_clkcal$(ObjectSuffix) -MF$(IntermediateDirectory)/driver_driver_clkcal$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/driver_driver_clkcal$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/driver_driver_clkcal$(PreprocessSuffix): ../../../../components/driver/driver_clkcal.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/driver_driver_clkcal$(PreprocessSuffix) ../../../../components/driver/driver_clkcal.c

$(IntermediateDirectory)/driver_driver_flash$(ObjectSuffix): ../../../../components/driver/driver_flash.c  
	$(CC) $(SourceSwitch) ../../../../components/driver/driver_flash.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/driver_driver_flash$(ObjectSuffix) -MF$(IntermediateDirectory)/driver_driver_flash$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/driver_driver_flash$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/driver_driver_flash$(PreprocessSuffix): ../../../../components/driver/driver_flash.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/driver_driver_flash$(PreprocessSuffix) ../../../../components/driver/driver_flash.c

$(IntermediateDirectory)/driver_driver_gpadc$(ObjectSuffix): ../../../../components/driver/driver_gpadc.c  
	$(CC) $(SourceSwitch) ../../../../components/driver/driver_gpadc.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/driver_driver_gpadc$(ObjectSuffix) -MF$(IntermediateDirectory)/driver_driver_gpadc$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/driver_driver_gpadc$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/driver_driver_gpadc$(PreprocessSuffix): ../../../../components/driver/driver_gpadc.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/driver_driver_gpadc$(PreprocessSuffix) ../../../../components/driver/driver_gpadc.c

$(IntermediateDirectory)/driver_driver_gpio$(ObjectSuffix): ../../../../components/driver/driver_gpio.c  
	$(CC) $(SourceSwitch) ../../../../components/driver/driver_gpio.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/driver_driver_gpio$(ObjectSuffix) -MF$(IntermediateDirectory)/driver_driver_gpio$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/driver_driver_gpio$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/driver_driver_gpio$(PreprocessSuffix): ../../../../components/driver/driver_gpio.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/driver_driver_gpio$(PreprocessSuffix) ../../../../components/driver/driver_gpio.c

$(IntermediateDirectory)/driver_driver_iic$(ObjectSuffix): ../../../../components/driver/driver_iic.c  
	$(CC) $(SourceSwitch) ../../../../components/driver/driver_iic.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/driver_driver_iic$(ObjectSuffix) -MF$(IntermediateDirectory)/driver_driver_iic$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/driver_driver_iic$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/driver_driver_iic$(PreprocessSuffix): ../../../../components/driver/driver_iic.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/driver_driver_iic$(PreprocessSuffix) ../../../../components/driver/driver_iic.c

$(IntermediateDirectory)/driver_driver_ledc$(ObjectSuffix): ../../../../components/driver/driver_ledc.c  
	$(CC) $(SourceSwitch) ../../../../components/driver/driver_ledc.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/driver_driver_ledc$(ObjectSuffix) -MF$(IntermediateDirectory)/driver_driver_ledc$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/driver_driver_ledc$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/driver_driver_ledc$(PreprocessSuffix): ../../../../components/driver/driver_ledc.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/driver_driver_ledc$(PreprocessSuffix) ../../../../components/driver/driver_ledc.c

$(IntermediateDirectory)/driver_driver_spim$(ObjectSuffix): ../../../../components/driver/driver_spim.c  
	$(CC) $(SourceSwitch) ../../../../components/driver/driver_spim.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/driver_driver_spim$(ObjectSuffix) -MF$(IntermediateDirectory)/driver_driver_spim$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/driver_driver_spim$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/driver_driver_spim$(PreprocessSuffix): ../../../../components/driver/driver_spim.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/driver_driver_spim$(PreprocessSuffix) ../../../../components/driver/driver_spim.c

$(IntermediateDirectory)/driver_driver_spis$(ObjectSuffix): ../../../../components/driver/driver_spis.c  
	$(CC) $(SourceSwitch) ../../../../components/driver/driver_spis.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/driver_driver_spis$(ObjectSuffix) -MF$(IntermediateDirectory)/driver_driver_spis$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/driver_driver_spis$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/driver_driver_spis$(PreprocessSuffix): ../../../../components/driver/driver_spis.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/driver_driver_spis$(PreprocessSuffix) ../../../../components/driver/driver_spis.c

$(IntermediateDirectory)/driver_driver_sys$(ObjectSuffix): ../../../../components/driver/driver_sys.c  
	$(CC) $(SourceSwitch) ../../../../components/driver/driver_sys.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/driver_driver_sys$(ObjectSuffix) -MF$(IntermediateDirectory)/driver_driver_sys$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/driver_driver_sys$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/driver_driver_sys$(PreprocessSuffix): ../../../../components/driver/driver_sys.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/driver_driver_sys$(PreprocessSuffix) ../../../../components/driver/driver_sys.c

$(IntermediateDirectory)/driver_driver_timer$(ObjectSuffix): ../../../../components/driver/driver_timer.c  
	$(CC) $(SourceSwitch) ../../../../components/driver/driver_timer.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/driver_driver_timer$(ObjectSuffix) -MF$(IntermediateDirectory)/driver_driver_timer$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/driver_driver_timer$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/driver_driver_timer$(PreprocessSuffix): ../../../../components/driver/driver_timer.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/driver_driver_timer$(PreprocessSuffix) ../../../../components/driver/driver_timer.c

$(IntermediateDirectory)/driver_driver_uart$(ObjectSuffix): ../../../../components/driver/driver_uart.c  
	$(CC) $(SourceSwitch) ../../../../components/driver/driver_uart.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/driver_driver_uart$(ObjectSuffix) -MF$(IntermediateDirectory)/driver_driver_uart$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/driver_driver_uart$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/driver_driver_uart$(PreprocessSuffix): ../../../../components/driver/driver_uart.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/driver_driver_uart$(PreprocessSuffix) ../../../../components/driver/driver_uart.c

$(IntermediateDirectory)/driver_driver_wdt$(ObjectSuffix): ../../../../components/driver/driver_wdt.c  
	$(CC) $(SourceSwitch) ../../../../components/driver/driver_wdt.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/driver_driver_wdt$(ObjectSuffix) -MF$(IntermediateDirectory)/driver_driver_wdt$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/driver_driver_wdt$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/driver_driver_wdt$(PreprocessSuffix): ../../../../components/driver/driver_wdt.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/driver_driver_wdt$(PreprocessSuffix) ../../../../components/driver/driver_wdt.c

$(IntermediateDirectory)/misc_log_dbg$(ObjectSuffix): ../../../../components/misc/log_dbg.c  
	$(CC) $(SourceSwitch) ../../../../components/misc/log_dbg.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/misc_log_dbg$(ObjectSuffix) -MF$(IntermediateDirectory)/misc_log_dbg$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/misc_log_dbg$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/misc_log_dbg$(PreprocessSuffix): ../../../../components/misc/log_dbg.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/misc_log_dbg$(PreprocessSuffix) ../../../../components/misc/log_dbg.c

$(IntermediateDirectory)/hal_clock_hal_clock$(ObjectSuffix): ../../../../modules/hal_clock/hal_clock.c  
	$(CC) $(SourceSwitch) ../../../../modules/hal_clock/hal_clock.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/hal_clock_hal_clock$(ObjectSuffix) -MF$(IntermediateDirectory)/hal_clock_hal_clock$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/hal_clock_hal_clock$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/hal_clock_hal_clock$(PreprocessSuffix): ../../../../modules/hal_clock/hal_clock.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/hal_clock_hal_clock$(PreprocessSuffix) ../../../../modules/hal_clock/hal_clock.c


-include $(IntermediateDirectory)/*$(DependSuffix)
