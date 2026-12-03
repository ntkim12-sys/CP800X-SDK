##
## Auto Generated makefile by CDK
## Do not modify this file, and any manual changes will be erased!!!   
##
## BuildSet
ProjectName            :=gpio
ConfigurationName      :=BuildSet
WorkspacePath          :=./
ProjectPath            :=./
IntermediateDirectory  :=Obj
OutDir                 :=$(IntermediateDirectory)
User                   :=Administrator
Date                   :=26/06/2026
CDKPath                :=D:/C-Sky/CDK
ToolchainPath          :=D:/C-Sky/CDKRepo/Toolchain/XTGccElfNewlib/V3.2.0/R/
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
OutputFile             :=$(ProjectName)
ObjectSwitch           :=-o 
ArchiveOutputSwitch    := 
PreprocessOnlySwitch   :=-E
PreprocessOnlyDisableLineSwitch   :=-P
ObjectsFileList        :=$(IntermediateDirectory)/gpio.txt
MakeDirCommand         :=mkdir
LinkOptions            := -mcpu=e902m  -nostartfiles -Wl,--gc-sections -T"$(ProjectPath)/../../../../components/core/cp800x_2g4_flash.ld" -pipe 
LinkOtherFlagsOption   :=
IncludePackagePath     :=
IncludeCPath           := $(IncludeSwitch). $(IncludeSwitch).. $(IncludeSwitch)../../../../components/ble/v0/utils $(IncludeSwitch)../../../../components/core/riscv/E902 $(IncludeSwitch)../../../../components/driver $(IncludeSwitch)../../../../components/header $(IncludeSwitch)../../../../components/libraries $(IncludeSwitch)../../../../components/libraries/24g $(IncludeSwitch)../../../../components/misc $(IncludeSwitch)../../../../modules/hal_clock $(IncludeSwitch)../../../../modules/hal_gpio  
IncludeAPath           := $(IncludeSwitch). $(IncludeSwitch).. $(IncludeSwitch)../../../../components/ble/v0/utils $(IncludeSwitch)../../../../components/core/riscv/E902 $(IncludeSwitch)../../../../components/driver $(IncludeSwitch)../../../../components/header $(IncludeSwitch)../../../../components/libraries $(IncludeSwitch)../../../../components/libraries/24g $(IncludeSwitch)../../../../components/misc $(IncludeSwitch)../../../../modules/hal_adv $(IncludeSwitch)../../../../modules/hal_clock $(IncludeSwitch)../../../../modules/hal_gpio $(IncludeSwitch)../../../../modules/hal_sleep $(IncludeSwitch)../../../../modules/hal_timer  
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
CXXFLAGS :=-mcpu=e902m -Os  -g3  -Wall -ffunction-sections -fdata-sections -pipe 
CFLAGS   :=-mcpu=e902m -Os  -g3  -Wall -ffunction-sections -fdata-sections -pipe 
ASFLAGS  :=-mcpu=e902m  -Wa,-gdwarf-2 -ffunction-sections -fdata-sections -pipe 
PreprocessFlags  :=-mcpu=e902m -Os    -Wall -ffunction-sections -fdata-sections -pipe 


Objects0=$(IntermediateDirectory)/LVD_main$(ObjectSuffix) $(IntermediateDirectory)/app_app_main$(ObjectSuffix) $(IntermediateDirectory)/app_app_isr$(ObjectSuffix) $(IntermediateDirectory)/misc_log_dbg$(ObjectSuffix) $(IntermediateDirectory)/driver_driver_clkcal$(ObjectSuffix) $(IntermediateDirectory)/driver_driver_gpadc$(ObjectSuffix) $(IntermediateDirectory)/driver_driver_gpio$(ObjectSuffix) $(IntermediateDirectory)/driver_driver_iic$(ObjectSuffix) $(IntermediateDirectory)/driver_driver_spim$(ObjectSuffix) $(IntermediateDirectory)/driver_driver_timer$(ObjectSuffix) \
	$(IntermediateDirectory)/driver_driver_uart$(ObjectSuffix) $(IntermediateDirectory)/driver_driver_wdt$(ObjectSuffix) $(IntermediateDirectory)/driver_driver_lvd$(ObjectSuffix) 



Objects=$(Objects0) 

##
## Main Build Targets 
##
.PHONY: all
all: $(IntermediateDirectory)/$(OutputFile)

$(IntermediateDirectory)/$(OutputFile):  $(Objects) Always_Link 
	$(LinkerName) $(OutputSwitch) $(IntermediateDirectory)/$(OutputFile)$(ExeSuffix) $(LinkerNameoption) @$(ObjectsFileList) $(LibraryPathSwitch)F:/cust_project/CP800X_SDK_PUBULIC/SDK_CP800X_V1011_20260613/SDK_CP800X_V1011_20260615/components/libraries  -Wl,--whole-archive $(LibrarySwitch)startlib   -Wl,--no-whole-archive  $(LinkOptions) $(LibPath) $(Libs) $(LinkOtherFlagsOption)
	$(OBJDUMP) $(ObjdumpSwitch) $(ProjectPath)/$(IntermediateDirectory)/$(OutputFile)$(ExeSuffix)  > $(ProjectPath)/Lst/$(OutputFile)$(DisassemSuffix) 
	@echo size of target:
	@$(SIZE) $(ProjectPath)$(IntermediateDirectory)/$(OutputFile)$(ExeSuffix) 
	@echo -n checksum value of target:  
	@$(CHECKSUM) $(ProjectPath)/$(IntermediateDirectory)/$(OutputFile)$(ExeSuffix) 
	@gpio.modify.bat $(IntermediateDirectory) $(OutputFile)$(ExeSuffix) 

Always_Link:


##
## Objects
##
$(IntermediateDirectory)/LVD_main$(ObjectSuffix): ../main.c  
	$(CC) $(SourceSwitch) ../main.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/LVD_main$(ObjectSuffix) -MF$(IntermediateDirectory)/LVD_main$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/LVD_main$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/LVD_main$(PreprocessSuffix): ../main.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/LVD_main$(PreprocessSuffix) ../main.c

$(IntermediateDirectory)/app_app_main$(ObjectSuffix): ../app/app_main.c  
	$(CC) $(SourceSwitch) ../app/app_main.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/app_app_main$(ObjectSuffix) -MF$(IntermediateDirectory)/app_app_main$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/app_app_main$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/app_app_main$(PreprocessSuffix): ../app/app_main.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/app_app_main$(PreprocessSuffix) ../app/app_main.c

$(IntermediateDirectory)/app_app_isr$(ObjectSuffix): ../app/app_isr.c  
	$(CC) $(SourceSwitch) ../app/app_isr.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/app_app_isr$(ObjectSuffix) -MF$(IntermediateDirectory)/app_app_isr$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/app_app_isr$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/app_app_isr$(PreprocessSuffix): ../app/app_isr.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/app_app_isr$(PreprocessSuffix) ../app/app_isr.c

$(IntermediateDirectory)/misc_log_dbg$(ObjectSuffix): ../../../../components/misc/log_dbg.c  
	$(CC) $(SourceSwitch) ../../../../components/misc/log_dbg.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/misc_log_dbg$(ObjectSuffix) -MF$(IntermediateDirectory)/misc_log_dbg$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/misc_log_dbg$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/misc_log_dbg$(PreprocessSuffix): ../../../../components/misc/log_dbg.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/misc_log_dbg$(PreprocessSuffix) ../../../../components/misc/log_dbg.c

$(IntermediateDirectory)/driver_driver_clkcal$(ObjectSuffix): ../../../../components/driver/driver_clkcal.c  
	$(CC) $(SourceSwitch) ../../../../components/driver/driver_clkcal.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/driver_driver_clkcal$(ObjectSuffix) -MF$(IntermediateDirectory)/driver_driver_clkcal$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/driver_driver_clkcal$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/driver_driver_clkcal$(PreprocessSuffix): ../../../../components/driver/driver_clkcal.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/driver_driver_clkcal$(PreprocessSuffix) ../../../../components/driver/driver_clkcal.c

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

$(IntermediateDirectory)/driver_driver_spim$(ObjectSuffix): ../../../../components/driver/driver_spim.c  
	$(CC) $(SourceSwitch) ../../../../components/driver/driver_spim.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/driver_driver_spim$(ObjectSuffix) -MF$(IntermediateDirectory)/driver_driver_spim$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/driver_driver_spim$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/driver_driver_spim$(PreprocessSuffix): ../../../../components/driver/driver_spim.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/driver_driver_spim$(PreprocessSuffix) ../../../../components/driver/driver_spim.c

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

$(IntermediateDirectory)/driver_driver_lvd$(ObjectSuffix): ../../../../components/driver/driver_lvd.c  
	$(CC) $(SourceSwitch) ../../../../components/driver/driver_lvd.c $(CFLAGS) -MMD -MP -MT$(IntermediateDirectory)/driver_driver_lvd$(ObjectSuffix) -MF$(IntermediateDirectory)/driver_driver_lvd$(DependSuffix) $(ObjectSwitch)$(IntermediateDirectory)/driver_driver_lvd$(ObjectSuffix) $(IncludeCPath) $(IncludePackagePath)
Lst/driver_driver_lvd$(PreprocessSuffix): ../../../../components/driver/driver_lvd.c
	$(CC) $(CFLAGS)$(IncludeCPath) $(PreprocessOnlySwitch) $(OutputSwitch) Lst/driver_driver_lvd$(PreprocessSuffix) ../../../../components/driver/driver_lvd.c


-include $(IntermediateDirectory)/*$(DependSuffix)
