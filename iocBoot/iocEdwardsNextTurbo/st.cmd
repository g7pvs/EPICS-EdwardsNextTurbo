#!../../bin/linux-x86_64/EdwardsNextTurbo

#- SPDX-FileCopyrightText: 2003 Argonne National Laboratory
#-
#- SPDX-License-Identifier: EPICS

#- You may have to change EdwardsNextTurbo to something else
#- everywhere it appears in this file

< envPaths
epicsEnvSet "STREAM_PROTOCOL_PATH" "$(TOP)/db"

epicsEnvSet "P" "$(P=EdwardsNextTurbo)"
epicsEnvSet "R" "$(R=Test)"
epicsEnvSet "TTY" "$(TTY=/dev/ttyUSB0)"

cd "${TOP}"
## Register all support components
dbLoadDatabase "dbd/EdwardsNextTurbo.dbd"
EdwardsNextTurbo_registerRecordDeviceDriver pdbbase

#drvAsynSerialPortConfigure("L0","$(TTY)",0,0,0)

drvAsynSerialPortConfigure("TS-VA-TURBO-01", "/dev/ttyUSB0", 100, 0, 0) asynSetOption("TS-VA-TURBO-01", 0, "baud", "9600") asynSetOption("TS-VA-TURBO-01", 0, "parity", "none") asynSetOption("TS-VA-TURBO-01", 0, "bits", "8") asynSetOption("TS-VA-TURBO-01", 0, "stop", "1") asynSetTraceIOMask("TS-VA-TURBO-01", -1, 0x2) asynSetTraceMask("TS-VA-TURBO-01", -1, 0x9)

## Load record instances
#dbLoadRecords("db/EdwardsNextTurbo.db","user=trev", "P=$(P),R=$(R),PORT=L0,A=0")
dbLoadRecords("db/devEdwardsNextTurbo.db", "P=$(P),R=$(R),port=TS-VA-TURBO-01,A=0")
#dbLoadRecords("db/example_EdwardsNextTurbo.db")

cd "${TOP}/iocBoot/${IOC}"
iocInit

## Start any sequence programs
#seq sncxxx,"user=trev"
