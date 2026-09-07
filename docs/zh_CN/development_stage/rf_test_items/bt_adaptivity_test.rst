蓝牙自适应测试
=================================

:link_to_translation:`en:[English]`

经典蓝牙自适应测试设备以跳频方式工作且蓝牙信号的功率谱密度 (power spectral density, PSD) 大于 10 dBm/MHz 时，满足一定的参数要求，从而避免对其他无线设备造成干扰。

.. note::

  - 如果设备的蓝牙信号 PSD 低于 10 dBm/MHz，可采用干扰缓解技术（等效占用率 ≤ 10%），这样就无需进行蓝牙自适应测试。
  - 如果设备的蓝牙信号 PSD 高于 10 dBm/MHz，可选择基于跳频的发射前搜寻机制 (listen before talk, LBT) 进行蓝牙自适应测试。

搭建测试环境
---------------------------

.. figure:: ../../../_static/rf_test_tool/ble_adaptive_connection.png
    :align: center
    :scale: 80%

    测试环境连接示意图

- 按上图所示，使用两片 {IDF_TARGET_NAME} 模组分别与串口通信板连接，并通过射频连接线接入自适应测试系统。

- 其中一片模组作为陪测设备 (Slave)，与另一片待测设备 (Master) 上电后即可建立连接，连接成功后即可开始测试。

.. note::

    - 待测设备的 CHIP_EN 管脚默认上拉，如果产品设计中未拉高，需要手动将 CHIP_EN 接到 3V3 管脚。
    - 部分串口通信板内部已交换 RXD 和 TXD，无需反接，需根据实际情况调整接线。
    - {IDF_TARGET_NAME} 具有上电自校准功能，因此待测设备上电测试前需先将射频连接线连接至测试仪器。

烧录固件
------------------

{IDF_TARGET_BT_ADAPTIVITY_FIRMWARE:default="联系乐鑫获取最新固件"}

1. 打开 :ref:`download-tool`。

2. 设置 ``ChipType``，``Com Port``，``Baud Rate``，点击 ``Open``，选择下载到 ``Flash``。

3. 将 {IDF_TARGET_BT_ADAPTIVITY_FIRMWARE} 通过 ``UART`` 烧录至 ``0x2000``。

.. figure:: ../../../_static/rf_test_tool/bt_adaptivity_firmware.png
    :align: center
    :scale: 80%

    烧录固件示意图

Master 设备和 Slave 设备需烧录对应固件，以支持自动连接测试。烧录完成后，继续以下步骤进行测试。

开始测试
---------------------------

当前蓝牙测试固件已默认配置连接和发包测试，上电建立连接后即可开启自适应测试。


