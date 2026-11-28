#!/bin/bash
# Print the PCI address (0000:bb:dd.f) of the NVIDIA GPU with the given UUID.
# Needs the nvidia driver bound. Bus numbers can change between boots; UUIDs do not.
# Usage: GPU=$(./gpu_by_uuid.sh GPU-822abb6a-a76b-7c7e-ea28-aa593a4b63f8)
uuid="${1:?usage: gpu_by_uuid.sh GPU-uuid}"
nvidia-smi --query-gpu=uuid,pci.bus_id --format=csv,noheader \
	| awk -F', ' -v u="$uuid" '$1 == u { sub(/^00000000:/, "0000:", $2); print $2; found=1 } END { exit !found }'
