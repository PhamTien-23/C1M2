# Nhúng tệp sources.mk vào
include sources.mk

# Tên file đầu ra (executable file)
TARGET = c1m2

# Các cờ biên dịch cơ bản (chung cho cả 2 nền tảng)
CFLAGS = -Wall -Werror -g -O0 -std=c99

# Cấu hình theo từng nền tảng
ifeq ($(PLATFORM), MSP432)
    # Trình biên dịch và công cụ cho cấu trúc ARM
    CC = arm-none-eabi-gcc
    SIZE = arm-none-eabi-size
    OBJDUMP = arm-none-eabi-objdump
    
    # Các thông số về phần cứng của MSP432
    LINKER_FILE = ../msp432p401r.lds
    CPU = cortex-m4
    ARCH = armv7e-m
    SPECS = nosys.specs
    
    # Cờ đặc tả phần cứng (Architecture flags)
    ARCH_FLAGS = -mcpu=$(CPU) -mthumb -march=$(ARCH) -mfloat-abi=hard -mfpu=fpv4-sp-d16 --specs=$(SPECS)
    
    # Gộp cờ phần cứng vào CFLAGS và thiết lập cờ liên kết (LDFLAGS)
    CFLAGS += $(ARCH_FLAGS)
    LDFLAGS = -Wl,-Map=$(TARGET).map -T $(LINKER_FILE)
else
    # Cấu hình cho máy Host (mặc định)
    CC = gcc
    SIZE = size
    OBJDUMP = objdump
    LDFLAGS = -Wl,-Map=$(TARGET).map
endif

# Biến đổi đuôi danh sách file .c thành .o và .d
OBJS = $(SRCS:.c=.o)
DEPS = $(SRCS:.c=.d)

# Khai báo các lệnh không phải là file thực
.PHONY: build clean

# Yêu cầu 1: Build target
# Target này cần có file $(TARGET).out và các file $(DEPS)
build: $(TARGET).out $(DEPS)

# Quy tắc liên kết (Linking) các file .o thành file thực thi (.out)
$(TARGET).out: $(OBJS)
	$(CC) $(CFLAGS) -D$(PLATFORM) $(LDFLAGS) $(OBJS) -o $@
	$(SIZE) $@
	$(OBJDUMP) -D $@ > $(TARGET).asm

# Quy tắc biên dịch (Compile) các file .c thành object file .o
%.o: %.c
	$(CC) -c $(CFLAGS) -D$(PLATFORM) $< -o $@

# Quy tắc tạo file dependency .d theo đúng cú pháp ở screenshot
%.d: %.c
	$(CC) -E -M -D$(PLATFORM) $(INCLUDES) $< -o $@

# Yêu cầu 2: Lệnh clean xóa các file sinh ra trong quá trình build
clean:
	rm -f *.i *.d *.asm *.o *.map *.out
