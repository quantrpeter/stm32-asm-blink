This repo is for STM32 raw assembly coding

**References:**

Your STM32F411 and STM32L476RG use **Cortex-M4**, which has an **MPU**, not an MMU.

- **MPU**: memory protection regions, permissions, execute-never, memory attributes.
- **MMU**: page tables, virtual-to-physical address translation, demand paging. Cortex-M4 does not provide this.

Start with **[ST PM0214 — STM32 Cortex-M4 MCUs and MPUs programming manual](https://www.st.com/resource/en/programming_manual/pm0214-stm32-cortexm4-mcus-and-mpus-programming-manual-stmicroelectronics.pdf)**:

- **Section 2.2**: memory model and memory map.
- **Section 4.2, page 193**: Memory Protection Unit.
- **Sections 4.2.5–4.2.9**: MPU registers.
- **Section 4.4**: System Control Block, including `VTOR` and fault registers.

For the authoritative architecture specification, use **[Arm DDI0403 — Armv7-M Architecture Reference Manual](https://developer.arm.com/documentation/ddi0403/latest/)**. It covers the Protected Memory System Architecture, **PMSAv7**, used by Cortex-M4.

For actual paging and MMU programming, you need a different processor family, such as **Cortex-A** with **VMSA**, or **STM32MP1**. The STM32MP1’s Cortex-A7 supports an MMU; its Cortex-M4 still uses an MPU. It covers the Protected Memory System Architecture, PMSAv7, used by Cortex-M4.

For actual paging and MMU programming, you need a different processor family, such as Cortex-A with VMSA, or STM32MP1. The STM32MP1’s Cortex-A7 supports an MMU; its Cortex-M4 still uses an MPU.
