.PHONY: mali_base clean

all: mali_base dma_buf_test_exporter protected_memory_allocator

mali_base:
	$(MAKE) -C  drivers/gpu/arm/midgard

dma_buf_test_exporter:
	$(MAKE) -C drivers/base/arm/dma_buf_test_exporter

protected_memory_allocator:
	$(MAKE) -C drivers/base/arm/protected_memory_allocator

clean:
	$(MAKE) -C drivers/gpu/arm/midgard clean
	$(MAKE) -C drivers/base/arm/dma_buf_test_exporter clean
