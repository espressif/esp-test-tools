生产阶段
***************

:link_to_translation:`en:[English]`

针对生产阶段，本仓库提供了如下工具和资源，旨在简化制造流程：

.. list::

    - :doc:`Flash 下载工具 <tools/flash_download_tool>` 用于将固件烧录到 flash，支持多种芯片型号和烧录配置，帮助用户快速高效地进行固件更新和设备调试。

    :not esp32h2 and not esp32h21 and not esp32h4: - :doc:`乐鑫产测指南 <tools/esp_production_testing_guide>` 介绍了乐鑫 IC 平台相关 Wi-Fi 产品的生产测试方案，为客户在进行 Wi-Fi 产品生产时，提供生产测试方案的相关参考。

    - :doc:`模组治具制作规范 <instructions/test_fixture_mfg_inst>` 介绍了 Wi-Fi 模组治具的制作规范，避免由于夹具没有统一制作规范导致在产测过程中引起的各种问题。

    :esp32 or esp32c2 or esp32c3 or esp32c5 or esp32c6 or esp32c61 or esp32s3 or esp32s31 or esp32h2 or esp32h21 or esp32h4: - :doc:`Matter QR 二维码生成工具 <tools/matter_qr_code_generator>` 用于生成 Matter 设备配网二维码，方便用户通过扫描二维码快速将设备添加到智能家居网络中，简化设备的配置和连接过程。
