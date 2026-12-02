# SPDX-FileCopyrightText: 2003 Argonne National Laboratory
#
# SPDX-License-Identifier: EPICS

TOP=../..

include $(TOP)/configure/CONFIG
#----------------------------------------
#  ADD MACRO DEFINITIONS AFTER THIS LINE
#=============================

#=============================
# Build the IOC application

PROD_IOC = EdwardsNextTurbo
# EdwardsNextTurbo.dbd will be created and installed
DBD += EdwardsNextTurbo.dbd

# EdwardsNextTurbo.dbd will be made up from these files:
EdwardsNextTurbo_DBD += base.dbd
EdwardsNextTurbo_DBD += stream.dbd
EdwardsNextTurbo_DBD += drvAsynSerialPort.dbd
EdwardsNextTurbo_DBD += calcSupport.dbd
EdwardsNextTurbo_DBD += PVAServerRegister.dbd
EdwardsNextTurbo_DBD += qsrv.dbd

# Include dbd files from all support applications:
#EdwardsNextTurbo_DBD += xxx.dbd

# Add all the support libraries needed by this IOC
#EdwardsNextTurbo_LIBS += xxx
EdwardsNextTurbo_LIBS += qsrv
EdwardsNextTurbo_LIBS += $(EPICS_BASE_PVA_CORE_LIBS)

# EdwardsNextTurbo_registerRecordDeviceDriver.cpp derives from EdwardsNextTurbo.dbd
EdwardsNextTurbo_SRCS += EdwardsNextTurbo_registerRecordDeviceDriver.cpp

# Build the main IOC entry point on workstation OSs.
EdwardsNextTurbo_SRCS_DEFAULT += EdwardsNextTurboMain.cpp
EdwardsNextTurbo_SRCS_vxWorks += -nil-

# Add support from base/src/vxWorks if needed
#EdwardsNextTurbo_OBJS_vxWorks += $(EPICS_BASE_BIN)/vxComLibrary

# Finally link to the EPICS Base libraries
EdwardsNextTurbo_LIBS += $(EPICS_BASE_IOC_LIBS)
EdwardsNextTurbo_LIBS += stream asyn calc

#===========================

include $(TOP)/configure/RULES
#----------------------------------------
#  ADD RULES AFTER THIS LINE

