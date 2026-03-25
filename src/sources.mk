# Khai báo các tệp nguồn và thư mục Include chung cho cả 2 nền tảng
SRCS = main.c memory.c
INCLUDES = -I../include/common

# Nếu biên dịch cho MSP432, thêm các tệp và thư mục đặc thù của vi điều khiển
ifeq ($(PLATFORM), MSP432)
    SRCS += startup_msp432p401r_gcc.c \
            system_msp432p401r.c \
            interrupts_msp432p401r_gcc.c
            
    INCLUDES += -I../include/CMSIS -I../include/msp432
endif
