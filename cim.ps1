#CIM is a standard way for the Operating System and software (like PowerShell) to access hardware information in a common format.
#CIM (Common Information Model) is a standard that provides a common way to represent and access system, hardware, and OS information.

Get-CIM
#it will give cim classes
#some start with CIM and some start with WIN32

#CIM classes are designed to work across different operating 
#systems and are more general

#WIN32 classes,on the other hand, are specific to Windows and therefore provide more
#detailed information


#Most important classes are 'Win32_OperatingSystem' and 'Win32_processor'

 (Get-CimInstance Win32_OperatingSystem).OSArchitecture

 #Here it means create a CommomInterFaceModelobject of Win32_OperatingSystem LIke this we can use all it is very easy i think


#Wrting for my personal use beacuse i found it very important

#  CIM Class	            What it contains
# Win32_OperatingSystem   	OS + RAM info
# Win32_LogicalDisk	        Disk info
# Win32_Processor	        CPU info
# Win32_BIOS	            BIOS info
# Win32_NetworkAdapter	    Network info
# Win32_Process	            Running processes

# CIM Methods Are Special
# Invoke-CimMethod -ClassName Win32_ComputerSystem -MethodName Rename -Arguments @{Name="BestComputerEver"}

#CIM methods exist inside the CIM database, not directly as PowerShell object methods

#Find Out Total Amount of Memory in your system
(Get-CimInstance -ClassName Win32_OperatingSystem).TotalVisibleMemorySize/1MB
#diving with 1Mb because it give answer in KB if we divide by Mb so it converted into GB

#Find Out your current time zone
(Get-CimInstance -ClassName Win32_OperatingSystem).CurrentTimeZone

#Find the name of your computer's manufacturer
(Get-CimInstance -ClassName Win32_ComputerSystem).Manufacturer

#Find Out last time your system was bbooted
(Get-CimInstance -ClassName Win32_OperatingSystem).LastBootUpTime
