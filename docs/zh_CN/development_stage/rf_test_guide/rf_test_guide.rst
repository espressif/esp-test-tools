EspRFTestTool 工具包
=============================

:link_to_translation:`en:[English]`

**EspRFTestTool 工具包** 是乐鑫提供的射频测试工具，包含 EspRFTestTool 工具、DownloadTool 工具和 PowerLimitTool 工具。

- `EspRFTestTool 工具`_：进行射频测试。
- `DownloadTool 工具`_：下载射频测试所需的固件。
- `PowerLimitTool 工具`_：生成定制化的 phy_init_data 固件。

**下载地址**：:download:`EspRFTestTool 工具包 <https://dl.espressif.com/RF/EspRFTestTool_v5.2_Manual.zip>`

压缩包内含 EspRFTestTool 工具包和全部 :doc:`RF 测试项目 <../rf_test_items/index>` 所需的测试固件。熟悉测试流程的用户可直接使用这些固件。

.. note::

   本文中，**EspRFTestTool 工具包** 指三个工具的集合，而 **EspRFTestTool 工具** 指 EspRFTestTool 工具本身。

.. _esp-rf-test-tool:

EspRFTestTool 工具
---------------------------------

EspRFTestTool 工具包主界面就是 EspRFTestTool 工具，包含串口配置区、下载配置区、射频测试配置区，以及 Log 面板。

.. figure:: ../../../_static/rf_test_tool/esprftesttool_tool.png
    :align: center
    :scale: 80%

    EspRFTestTool 工具

串口配置区
^^^^^^^^^^^^^^^^^^^^^^^

.. figure:: ../../../_static/rf_test_tool/esprftesttool_com.png
    :align: center
    :scale: 80%

    EspRFTestTool 串口配置区

- **ChipType**：选择芯片型号。
- **COM**：选择串口号。
- **BaudRate**：选择波特率。
- **Open**：打开串口。
- **Close**：关闭串口。

串口配置完成后，可进行快速烧录和射频测试。

下载配置区
^^^^^^^^^^^^^^^^^^^^^^^

.. figure:: ../../../_static/rf_test_tool/esprftesttool_download.png
    :align: center
    :scale: 80%

    EspRFTestTool 下载配置区

一般使用 `DownloadTool 工具`_ 下载射频测试所需的固件。对于简单的固件，如非信令测试固件和自适应测试固件，可直接用 EspRFTestTool 工具烧录。

- 拉低 Boot 管脚后重新上电，使芯片进入下载模式。
- 默认通过 ``UART`` 烧录。
- 选择烧录至 ``flash``。
- 点击 ``Select Bin`` 选择要烧录的 bin 文件。
- 点击 ``Load Bin`` 开始烧录。
- 烧录完成后，拉高 Boot 管脚并重新上电，使芯片进入工作模式。

射频测试配置区
^^^^^^^^^^^^^^^^^^^^^^^

.. figure:: ../../../_static/rf_test_tool/esprftesttool_rftest.png
    :align: center
    :scale: 80%

    EspRFTestTool 射频测试配置区

烧录固件后，可进行相应的射频测试：

- **Wi-Fi Test**：Wi-Fi 非信令测试
- **BT Test**：蓝牙及低功耗蓝牙非信令测试
- **Wi-Fi Adaptivity**：Wi-Fi 自适应测试
- **Zigbee Test**：802.15.4 非信令测试
- **Manual**：输入串口指令

参数配置参见对应的射频测试文档。

Log 面板
^^^^^^^^^^^^^

Log 面板中用于展示工具状态，如需查看芯片串口打印 log，请使用通用串口助手，如 `友善串口助手 <http://alithon.com/downloads>`__。

.. _download-tool:

DownloadTool 工具
---------------------------------

在工具栏中点击 ``Tool``，选择 ``DownloadTool``，进入 DownloadTool 工具界面。

.. figure:: ../../../_static/rf_test_tool/downloadtool_main.png
    :align: center
    :scale: 80%

    DownloadTool 工具入口

按照以下步骤进行固件烧录：

- 设置芯片类型 ``Chip Type``、串口 ``COM Port``、波特率 ``Baud Rate``，然后点击 ``Open`` 打开串口。
- 选择烧录到 ``flash``。
- 选择要烧录的固件，下载到指定地址。
- 确认芯片已进入下载模式，点击 ``Start Load`` 开始烧录。烧录完成后显示 ``SUCC``。
- 烧录完成后，点击 ``Close`` 关闭串口。

.. figure:: ../../../_static/rf_test_tool/downloadtool_select.png
    :align: center
    :scale: 80%

    DownloadTool 界面

.. note::

  如何确认芯片进入下载模式：

  1. 关闭 DownloadTool 串口，打开通用串口助手，如 `友善串口助手 <http://alithon.com/downloads>`__。
  2. 配置串口号和波特率，拉低 Boot 管脚并重新上电，串口助手会打印 ``waiting for download`` 等 log。
  3. 关闭串口助手，打开 DownloadTool，开始烧录。
  4. 烧录完成后，拉高 Boot 管脚并重新上电，芯片进入工作模式。如有异常，用串口助手确认。

.. note::

    DownloadTool 默认烧录到 ``RAM``。如需指定烧录地址，需先切换到烧录至 ``flash``。

.. _power-limit-tool:

PowerLimitTool 工具
---------------------------------

PowerLimitTool 用于配置 Wi-Fi 输出功率，生成单国和多国的 phy_init_bin 文件，使产品满足各国或各地区的法规要求。

.. note::

  可使用以下几种方式来限制 Wi-Fi 功率，如多种方式共用，则取其功率的最小值：

  1. 调用 ``esp_wifi_start`` 后，调用 API ``esp_wifi_set_max_tx_power`` 限制 Wi-Fi 最大输出功率。详见 `API <https://docs.espressif.com/projects/esp-idf/zh_CN/latest/esp32/api-reference/network/esp_wifi.html#_CPPv425esp_wifi_set_max_tx_power6int8_t>`__。
  2. 在 menuconfig 中配置 ``Max Wi-Fi TX Power``，功能与上述 API 相同。
  3. 使用 ``Phy Init Bin`` 功能生成 phy_init_data.bin 文件，参见下文。

在 EspRFTestTool 主界面点击 ``Tool``，选择下拉列表中的 ``PowerLimitTool``，打开 PowerLimitTool 工具。

.. figure:: ../../../_static/rf_test_tool/powerlimit_open.png
    :align: center
    :scale: 80%

    PowerLimitTool 工具入口

1. 进入 PowerLimitTool 主界面，``Chip`` 下拉列表中显示当前工具版本支持的芯片型号，选择对应的芯片（以 ESP32-C3 为例）。

.. figure:: ../../../_static/rf_test_tool/powerlimit_main.png
    :align: center
    :scale: 80%

    PowerLimitTool 工具主界面

2. 点击 ``Select Table``，选择对应芯片的 TX Power Setting 表格。

.. figure:: ../../../_static/rf_test_tool/powerlimit_select.png
    :align: center
    :scale: 80%

    导入 TX Power Setting 表格

3. 点击 ``Open Table``，在国家码表中修改功率值，然后点击 ``Save Table``。

.. note::

  修改功率值的方法：

  1. 根据认证结果填写功率值，认证结果中给出功率衰减值：功率值 = 目标功率 - 衰减值 / 4。
  2. 如果修改了 ``Actual_Result``，上述公式中的目标功率改用 ``Actual_Result``。
  3. 不可增删表格内容。例如，FCC 仅支持 1~11 信道，因此建议 12~13 信道的功率值与 11 信道保持相同，且不要删除。
  4. 除低、高信道外，其余信道的功率值应与中间信道相同。
  5. NA 的部分不可修改。如果 ``Certification Code`` 无法下拉选择，表明表格被改动，需还原。

4. 保存功率改动后，在 ``Certification Code`` 下拉列表中选择所需认证，点击 ``Generate`` 生成对应国家码的 phy_init_bin 文件。

.. figure:: ../../../_static/rf_test_tool/powerlimit_country.png
    :align: center
    :scale: 80%

    修改 TX_Power_Setting

.. note::

  TX Power Setting 表格参数：

  1. **Config_Switch**：使能 ``Power_By_Rate`` 和 ``Power_Limit``，默认均为 ``Yes``，表示可调整。
  2. **PowerByRate_TargetPower**：各速率的目标功率，建议保持默认值。
  3. **Country_Table**：当前支持的国家（地区），可扩展。
  4. **Actual_Result**：模组实测功率，默认使用目标功率。
  5. **Default**：Default 国家码的功率配置，在国家码尚未确定时使用。
  6. **SRRC_1**：SRRC 国家码的功率配置，适用于中国大陆。
  7. **FCC_2**：FCC 国家码的功率配置，适用于美国。
  8. **CE_3**：CE 国家码的功率配置，适用于欧洲。
  9. **NCC_4**：NCC 国家码的功率配置，适用于台湾地区。
  10. **KCC_5**：KCC 国家码的功率配置，适用于韩国。
  11. **TELEC_6**：TELEC（旧称 MIC）国家码的功率配置，适用于日本。
  12. **IC_7**：IC 国家码的功率配置，适用于加拿大。

.. figure:: ../../../_static/rf_test_tool/powerlimit_generate.png
    :align: center
    :scale: 80%

    生成 phy_init_bin 文件

.. note::

    1. 下拉选项 ``Certification Code`` 中包含单个认证、``Multiple Country`` 以及 ``Custom``。
    2. 选择单个认证，生成该认证对应的一个 phy_init_bin 文件，除校验控制信息外共 128 字节。
    3. 选择 ``Multiple Country``，生成一个多国 phy_init_bin 文件，包含默认配置和 SRRC、FCC、CE、NCC、KCC、TELEC、IC 七国配置，共 8 * 128 字节。
    4. 选择 ``Custom`` 进行自定义，按所选内容生成单国或多国 phy_init_bin 文件。

{IDF_TARGET_RF_NON_SIGNALING_FIRMWARE_COPY:default="联系乐鑫获取最新固件", esp32="|ESP32 射频非信令测试固件|", esp32c2="|ESP32-C2 射频非信令测试固件 (26 MHz) or ESP32-C2 射频非信令测试固件 (40 MHz)|", esp32c3="|ESP32-C3 射频非信令测试固件|", esp32c6="|ESP32-C6 射频非信令测试固件|", esp32s2="|ESP32-S2 射频非信令测试固件|", esp32s3="|ESP32-S3 射频非信令测试固件|", esp8266="|ESP8266 射频非信令测试固件 (26 MHz) or ESP8266 射频非信令测试固件 (40 MHz)|", esp32h2="|ESP32-H2 射频非信令测试固件|"}

{IDF_TARGET_RF_NON_SIGNALING_FIRMWARE_ADDRESS:default="0x0", esp32="0x1000", esp32s2="0x1000", esp32s31="0x2000"}

5. 使用非信令或信令测试验证 phy_init_bin 是否生效。以非信令测试为例，首先使用 `DownloadTool 工具`_ 将生成的 phy_init_bin 文件下载到待测产品。

- 从 ``Tool`` 下拉列表中选择 ``DownloadTool``，打开 ``DownloadTool`` 界面。
- 参考 `DownloadTool 工具`_ 的步骤，将 phy_init_bin 文件和相应的 RF 测试固件烧录至 ``flash``。
- phy_init_bin 的烧录地址为 ``0x1fc000``，RF 测试固件 {IDF_TARGET_RF_NON_SIGNALING_FIRMWARE_COPY} 的烧录地址为 {IDF_TARGET_RF_NON_SIGNALING_FIRMWARE_ADDRESS}。

.. note::

    信令测试只需替换原有的 phy_init_bin。参见 :doc:`RF 测试项目 <../rf_test_items/index>` 中的相关文档。

.. figure:: ../../../_static/rf_test_tool/phyinit_download_start.png
    :align: center
    :scale: 80%

    烧录 phy_init_bin 文件

6. 用 Wi-Fi 仪器测量输出功率，确认 phy_init_bin 是否生效。

- 打开 `EspRFTestTool 工具`_。
- 选择 ``ChipType``、``COM``、``BaudRate``，点击 ``Open`` 打开串口。
- 打开 ``WiFi Test`` 界面，选择 ``Test Mode``、``Rate``、``BandWidth``、``Channel``。
- 设置 ``Attenuation`` 为 0，``Duty Cycle`` 为 10%。
- 不勾选 ``Certification EN`` 时不使能 Phy init，此时点击 ``start`` 开始发包测试，测得的功率代表模组的初始性能。
- 勾选 ``Certification EN`` 时使能 Phy init，此时点击 ``start`` 开始发包测试，测得的功率代表模组的认证功率性能。
- phy_init_bin 默认烧录地址为 ``0x1fc000``。如烧录地址变动，此处需相应修改。
- 对于 Multiple Country，可在 ``Certification Code`` 中选择其包含的认证国家代码。

.. figure:: ../../../_static/rf_test_tool/powerlimittool_rf_test_setting.png
    :align: center
    :scale: 80%

    RF Test 设置界面


.. only:: esp32

    {IDF_TARGET_NAME} 平均输出功率典型值
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

    .. list-table::
        :header-rows: 1
        :widths: 20 20
        :align: center

        * - 传输速率
          - 平均输出功率典型值 (dBm)
        * - 11b 1 Mbps
          - 19.5
        * - 11b 11 Mbps
          - 19.5
        * - 11g 6 Mbps
          - 18
        * - 11g 54 Mbps
          - 14
        * - 11n-20 MCS0
          - 18
        * - 11n-20 MCS7
          - 13
        * - 11n-40 MCS0
          - 18
        * - 11n-40 MCS7
          - 13


.. only:: esp32c2

    {IDF_TARGET_NAME} 平均输出功率典型值
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

    .. list-table::
        :header-rows: 1
        :widths: 20 20
        :align: center

        * - 传输速率
          - 平均输出功率典型值 (dBm)
        * - 11b 1M
          - 21
        * - 11b 11M
          - 21
        * - 11g 6M
          - 21
        * - 11g 54M
          - 19
        * - HT20-11n MCS0
          - 19
        * - HT20-11n MCS7
          - 18


.. only:: esp32s2

    {IDF_TARGET_NAME} 平均输出功率典型值
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

    .. list-table::
        :header-rows: 1
        :widths: 20 20
        :align: center

        * - 传输速率
          - 平均输出功率典型值 (dBm)
        * - 11b 1 Mbps
          - 19.5
        * - 11b 11 Mbps
          - 19.5
        * - 11g 6 Mbps
          - 18
        * - 11g 54 Mbps
          - 15
        * - 11n-20 MCS0
          - 18
        * - 11n-20 MCS7
          - 13.5
        * - 11n-40 MCS0
          - 18
        * - 11n-40 MCS7
          - 13.5


.. only:: esp32s3

    {IDF_TARGET_NAME} 平均输出功率典型值
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

    .. list-table::
        :header-rows: 1
        :widths: 20 20
        :align: center

        * - 传输速率
          - 平均输出功率典型值 (dBm)
        * - 11b 1M
          - 20.5
        * - 11b 11M
          - 20.5
        * - 11g 6M
          - 20
        * - 11g 54M
          - 18
        * - HT20-11n MCS0
          - 19
        * - HT20-11n MCS7
          - 17.5
        * - HT40-11n MCS0
          - 18.5
        * - HT40-11n MCS7
          - 17


.. only:: esp32s31

    {IDF_TARGET_NAME} 平均输出功率典型值
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

    .. list-table::
        :header-rows: 1
        :widths: 20 20
        :align: center

        * - 传输速率
          - 平均输出功率典型值 (dBm)
        * - 11b 1M
          - 21
        * - 11b 11M
          - 21
        * - 11g 6M
          - 20
        * - 11g 54M
          - 18
        * - HT20-11n MCS0
          - 20
        * - HT20-11n MCS7
          - 17
        * - HE20-11ax MCS0
          - 20
        * - HE20-11ax MCS7
          - 18
        * - HE20-11ax MCS9
          - 14
        * - HT40-11n MCS0
          - 19
        * - HT40-11n MCS7
          - 17


.. only:: esp32c3

    {IDF_TARGET_NAME} 平均输出功率典型值
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

    .. list-table::
        :header-rows: 1
        :widths: 20 20
        :align: center

        * - 传输速率
          - 平均输出功率典型值 (dBm)
        * - 11b 1 Mbps
          - 20.5
        * - 11b 11 Mbps
          - 20.5
        * - 11g 6 Mbps
          - 20
        * - 11g 54 Mbps
          - 18
        * - 11n-20 MCS0
          - 19
        * - 11n-20 MCS7
          - 17.5
        * - 11n-40 MCS0
          - 18.5
        * - 11n-40 MCS7
          - 17


.. only:: esp32c6

    {IDF_TARGET_NAME} 平均输出功率典型值
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

    .. list-table::
        :header-rows: 1
        :widths: 20 20
        :align: center

        * - 传输速率
          - 平均输出功率典型值 (dBm)
        * - 11b 1M
          - 21
        * - 11b 11M
          - 21
        * - 11g 6M
          - 20
        * - 11g 54M
          - 19
        * - HT20-11n MCS0
          - 19
        * - HT20-11n MCS7
          - 18
        * - HE20-11ax MCS0
          - 19
        * - HE20-11ax MCS7
          - 18
        * - HE20-11ax MCS9
          - 15
        * - HT40-11n MCS0
          - 19
        * - HT40-11n MCS7
          - 18


.. only:: esp32c61

    {IDF_TARGET_NAME} 平均输出功率典型值
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

    .. list-table::
        :header-rows: 1
        :widths: 20 20
        :align: center

        * - 传输速率
          - 平均输出功率典型值 (dBm)
        * - 11b 1M
          - 21
        * - 11b 11M
          - 21
        * - 11g 6M
          - 20
        * - 11g 54M
          - 18
        * - HT20-11n MCS0
          - 20
        * - HT20-11n MCS7
          - 17
        * - HE20-11ax MCS0
          - 20
        * - HE20-11ax MCS7
          - 17
        * - HE20-11ax MCS9
          - 15
        * - HT40-11n MCS0
          - 19
        * - HT40-11n MCS7
          - 17


.. only:: esp32c5

    {IDF_TARGET_NAME} 平均输出功率典型值
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

    .. list-table::
        :header-rows: 1
        :widths: 20 20
        :align: center

        * - 传输速率
          - 2.4G 平均输出功率典型值 (dBm)
        * - 11b 1M
          - 20
        * - 11b 11M
          - 20
        * - 11g 6M
          - 19
        * - 11g 54M
          - 17
        * - HT20-11n MCS0
          - 19
        * - HT20-11n MCS7
          - 17
        * - HE20-11ax MCS0
          - 19
        * - HE20-11ax MCS7
          - 17
        * - HE20-11ax MCS9
          - 15
        * - HT40-11n MCS0
          - 18
        * - HT40-11n MCS7
          - 16


    .. list-table::
        :header-rows: 1
        :widths: 20 20
        :align: center

        * - 传输速率
          - 5G 平均输出功率典型值 (dBm)
        * - 11a 6M
          - 18
        * - 11a 54M
          - 17
        * - HT20-11n MCS0
          - 18
        * - HT20-11n MCS7
          - 16
        * - VHT20-11ac MCS0
          - 18
        * - VHT20-11ac MCS7
          - 16
        * - HE20-11ax MCS0
          - 18
        * - HE20-11ax MCS7
          - 16
        * - HT40-11n MCS0
          - 17
        * - HT40-11n MCS7
          - 15




.. |ESP32 射频非信令测试固件| replace:: `ESP32 射频非信令测试固件 <https://dl.espressif.com/RF/ESP32_RFTest_V191_482eb73_20230724.bin>`__
.. |ESP32-C2 射频非信令测试固件 (26 MHz) or ESP32-C2 射频非信令测试固件 (40 MHz)| replace:: `ESP32-C2 射频非信令测试固件 (26 MHz) <https://dl.espressif.com/RF/ESP32-C2_RFTest_V203_26M_7a8831de_20240730.bin>`__ or `ESP32-C2 射频非信令测试固件 (40 MHz) <https://dl.espressif.com/RF/ESP32-C2_RFTest_V203_40M_7a8831de_20240730.bin>`__
.. |ESP32-C3 射频非信令测试固件| replace:: `ESP32-C3 射频非信令测试固件 <https://dl.espressif.com/RF/ESP32-C3_RFTest_V117_402fb258_20240902.bin>`__
.. |ESP32-C6 射频非信令测试固件| replace:: `ESP32-C6 射频非信令测试固件 <https://dl.espressif.com/RF/ESP32-C6_RFTest_V106_d12e5a3_20250711.bin>`__
.. |ESP32-S2 射频非信令测试固件| replace:: `ESP32-S2 射频非信令测试固件 <https://dl.espressif.com/RF/ESP32-S2_RFTest_V207_545e2ab_20230829.bin>`__
.. |ESP32-S3 射频非信令测试固件| replace:: `ESP32-S3 射频非信令测试固件 <https://dl.espressif.com/RF/ESP32-S3_RFTest_V112_b7bc9b9_20240430.bin>`__
.. |ESP8266 射频非信令测试固件 (26 MHz) or ESP8266 射频非信令测试固件 (40 MHz)| replace:: `ESP8266 射频非信令测试固件 (26 MHz) <https://dl.espressif.com/RF/ESP8266_RFTest_153_20231018_26M.bin>`__ or `ESP8266 射频非信令测试固件 (40 MHz) <https://dl.espressif.com/RF/ESP8266_RFTest_153_20231020_40M.bin>`__
.. |ESP32-H2 射频非信令测试固件| replace:: `ESP32-H2 射频非信令测试固件 <https://dl.espressif.com/RF/ESP32-H2_RFTest_V203_596642e_20250221.bin>`__

