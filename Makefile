CC ?= $(CROSS_COMPILE)gcc
O ?= build

TARGET ?= hello-sdk-app
TARGET_IP ?= 192.168.7.2

all: $(O)/$(TARGET)

$(O)/$(TARGET): $(O)/$(TARGET).o
	$(CC) $(CFLAGS) -o $@ $^ $(LDFLAGS)

$(O)/%.o: %.c
	mkdir -p $(O)
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -rf $(O)

phony+=install
install: $(O)/$(TARGET)
	scp $< root@$(TARGET_IP):/usr/bin/

.PHONY: $(phony)
