EspRFTestTool Toolkit
=====================

:link_to_translation:`zh_CN:[中文]`

The **EspRFTestTool toolkit** is a set of RF test tools from Espressif. It contains EspRFTestTool, DownloadTool, and PowerLimitTool.

- `EspRFTestTool`_: runs RF tests.
- `DownloadTool`_: downloads the firmware required for RF tests.
- `PowerLimitTool`_: generates custom phy_init_data firmware.

**Download Link**: :download:`EspRFTestTool toolkit <https://dl.espressif.com/RF/EspRFTestTool_v5.2_Manual.zip>`

The zip file contains the EspRFTestTool toolkit and all the firmware needed for :doc:`RF Test Items <../rf_test_items/index>`. Users who already know the test process can flash this firmware directly.

.. note::

   In this document, the **EspRFTestTool toolkit** refers to the collection of the three tools, while the **EspRFTestTool** refers to this single tool.

.. _esp-rf-test-tool:

EspRFTestTool
---------------------------------

The EspRFTestTool is the main interface of the toolkit. The interface contains the ``COM Port Configuration`` area, the ``Download Configuration`` area, the ``RF Test Configuration`` area, and the ``Log`` panel.

.. figure:: ../../../_static/rf_test_tool/esprftesttool_tool.png
    :align: center
    :scale: 80%

    EspRFTestTool

COM Port Configuration Area
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

.. figure:: ../../../_static/rf_test_tool/esprftesttool_com.png
    :align: center
    :scale: 80%

    EspRFTestTool COM Port Configuration Area

- **ChipType**: selects the chip.
- **COM**: selects the serial port number.
- **BaudRate**: selects the baud rate.
- **Open**: opens the serial port.
- **Close**: closes the serial port.

After you configure the serial port, you can flash firmware and run RF tests.

Download Configuration Area
^^^^^^^^^^^^^^^^^^^^^^^^^^^

.. figure:: ../../../_static/rf_test_tool/esprftesttool_download.png
    :align: center
    :scale: 80%

    EspRFTestTool Download Configuration Area

Use the `DownloadTool`_ to download the firmware required for RF tests. For simple firmware, such as non-signaling test firmware and adaptivity test firmware, you can flash it with EspRFTestTool directly.

- Pull down the Boot pin and re-power the chip to enter download mode.
- By default, flashing is conducted through ``UART``.
- Select ``flash`` to download to flash.
- Click ``Select Bin`` and select the bin file to flash.
- Click ``Load Bin`` to start flashing.
- When flashing is completed, pull up the Boot pin and re-power the chip to enter operation mode.

RF Test Configuration Area
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

.. figure:: ../../../_static/rf_test_tool/esprftesttool_rftest.png
    :align: center
    :scale: 80%

    EspRFTestTool RF Test Configuration Area

After you flash the firmware, run the matching RF test:

- **Wi-Fi Test**: Wi-Fi Non-Signaling Test
- **BT Test**: Bluetooth and Bluetooth LE Non-Signaling Test
- **Wi-Fi Adaptivity**: Wi-Fi Adaptivity Test
- **Zigbee Test**: 802.15.4 Non-Signaling Test
- **Manual**: serial port command input

For parameter settings, please refer to the corresponding RF test document.

Log Panel
^^^^^^^^^^

The Log panel displays the tool status. To view the log printed over the chip serial port, use a general serial port assistant such as `SerialPortUtility <http://alithon.com/downloads>`__.

.. _download-tool:

DownloadTool
---------------------------------

Click ``Tool`` in the toolbar and select ``DownloadTool`` to open the DownloadTool interface.

.. figure:: ../../../_static/rf_test_tool/downloadtool_main.png
    :align: center
    :scale: 80%

    Entry to DownloadTool

To flash the firmware:

- Set ``Chip Type``, ``COM Port``, and ``Baud Rate``, then click ``Open`` to open the serial port.
- Select ``flash`` to download to flash.
- Select the firmware and flash it to the specified address.
- Check that the chip has entered download mode, then click ``Start Load`` to start flashing. When flashing is completed, ``SUCC`` is displayed.
- When flashing is completed, click ``Close`` to close the serial port.

.. figure:: ../../../_static/rf_test_tool/downloadtool_select.png
    :align: center
    :scale: 80%

    DownloadTool Interface

.. note::

  To check whether the chip is in download mode:

  1. Close the DownloadTool serial port and open a general serial port assistant, such as `SerialPortUtility <http://alithon.com/downloads>`__.
  2. Set the serial port number and baud rate, pull down the Boot pin, and re-power the chip. The serial port assistant prints a log such as ``waiting for download``.
  3. Close the serial port assistant, open DownloadTool, and start flashing.
  4. When flashing is completed, pull up the Boot pin and re-power the chip to enter operation mode. If any abnormal behavior occurs, check it with the serial port assistant.

.. note::

    DownloadTool flashes to RAM by default. To set a flash address, switch to flashing to flash first.

.. _power-limit-tool:

PowerLimitTool
---------------------------------

PowerLimitTool configures Wi-Fi output power and generates single-country and multi-country phy_init_bin files, so that your products meet the regulatory requirements of different countries or regions.

.. note::

  The following methods can limit Wi-Fi power. When you use more than one, the lowest power value applies:

  1. Call the API ``esp_wifi_set_max_tx_power`` after ``esp_wifi_start`` to limit the maximum Wi-Fi output power. See the `API <https://docs.espressif.com/projects/esp-idf/en/latest/esp32/api-reference/network/esp_wifi.html#_CPPv425esp_wifi_set_max_tx_power6int8_t>`__.
  2. Set ``Max Wi-Fi TX Power`` in menuconfig. It provides the same function as the API above.
  3. Use the ``Phy Init Bin`` feature to generate the phy_init_data.bin file. For details, refer to the introduction below.

In the main EspRFTestTool interface, click ``Tool`` and select ``PowerLimitTool`` from the dropdown list to open the PowerLimitTool interface.

.. figure:: ../../../_static/rf_test_tool/powerlimit_open.png
    :align: center
    :scale: 80%

    Entry to PowerLimitTool

1. In the main interface of PowerLimitTool, click the ``Chip`` dropdown list to view the chips supported by the tool and select a chip (This section takes ESP32-C3 as an example).

.. figure:: ../../../_static/rf_test_tool/powerlimit_main.png
    :align: center
    :scale: 80%

    PowerLimitTool Main Interface

2. Click ``Select Table`` and select the TX Power Setting table for your chip.

.. figure:: ../../../_static/rf_test_tool/powerlimit_select.png
    :align: center
    :scale: 80%

    Importing TX Power Setting Table

3. Click ``Open Table``, change the power value in the country code table, and click ``Save Table``.

.. note::

  How to modify power values:

  1. Fill in the power value based on the certification result, which gives the power attenuation: power value = target power - attenuation value / 4.
  2. If you change ``Actual_Result``, use ``Actual_Result`` in place of the target power in the formula above.
  3. Do not add or delete table content. For example, FCC supports channels 1 – 11 only, so it is recommended to keep the power values of channels 12 – 13 in this table the same as channel 11, and not delete them.
  4. Except for the low and high channels, the power values of the other channels should be set to the same as the middle channel.
  5. The NA section cannot be modified. If the ``Certification Code`` dropdown list cannot be pulled down, it indicates that the table has been modified and needs to be restored.

4. After you save the power changes, select the certification you need from the ``Certification Code`` dropdown list and click ``Generate`` to generate the phy_init_bin file for that country code.

.. figure:: ../../../_static/rf_test_tool/powerlimit_country.png
    :align: center
    :scale: 80%

    Modifying TX_Power_Setting

.. note::

  TX Power Setting table parameters:

  1. **Config_Switch**: enables ``Power_By_Rate`` and ``Power_Limit``. Both are set to ``Yes`` by default, which means they can be adjusted.
  2. **PowerByRate_TargetPower**: target power for each rate. It is recommended to keep the default value.
  3. **Country_Table**: currently supported countries (regions). It is extensible.
  4. **Actual_Result**: measured power of the module. The target power is used by default.
  5. **Default**: power configuration for the "Default" country code, used before the country code is determined.
  6. **SRRC_1**: power configuration for the "SRRC" country code, used in Mainland China.
  7. **FCC_2**: power configuration for the "FCC" country code, used in the United States.
  8. **CE_3**: power configuration for the "CE" country code, used in Europe.
  9. **NCC_4**: power configuration for the "NCC" country code, used in Taiwan.
  10. **KCC_5**: power configuration for the "KCC" country code, used in South Korea.
  11. **TELEC_6**: power configuration for the "TELEC" (formerly "MIC") country code, used in Japan.
  12. **IC_7**: power configuration for the "IC" country code, used in Canada.

.. figure:: ../../../_static/rf_test_tool/powerlimit_generate.png
    :align: center
    :scale: 80%

    Generate phy_init_bin File

.. note::

    1. The ``Certification Code`` dropdown list includes options for a single certification, ``Multiple Country``, and ``Custom``.
    2. A single certification generates one phy_init_bin file for that certification. The file contains 128 bytes, excluding the verification control information.
    3. ``Multiple Country`` generates one multi-country phy_init_bin file that contains the default configuration and seven more for SRRC, FCC, CE, NCC, KCC, TELEC, and IC. The file contains 8 * 128 bytes.
    4. ``Custom`` generates a single-country or multi-country phy_init_bin file based on your selection.

{IDF_TARGET_RF_NON_SIGNALING_FIRMWARE_COPY:default="Contact Espressif for the latest firmware", esp32="|ESP32 RF Non-Signaling Test Firmware|", esp32c2="|ESP32-C2 RF Non-Signaling Test Firmware (26 MHz) or ESP32-C2 RF Non-Signaling Test Firmware (40 MHz)|", esp32c3="|ESP32-C3 RF Non-Signaling Test Firmware|", esp32c6="|ESP32-C6 RF Non-Signaling Test Firmware|", esp32s2="|ESP32-S2 RF Non-Signaling Test Firmware|", esp32s3="|ESP32-S3 RF Non-Signaling Test Firmware|", esp8266="|ESP8266 RF Non-Signaling Test Firmware (26 MHz) or ESP8266 RF Non-Signaling Test Firmware (40 MHz)|", esp32h2="|ESP32-H2 RF Non-Signaling Test Firmware|"}

{IDF_TARGET_RF_NON_SIGNALING_FIRMWARE_ADDRESS:default="0x0", esp32="0x1000", esp32s2="0x1000", esp32s31="0x2000"}

5. Verify whether phy_init_bin is effective using Non-Signaling or Signaling Test. Taking Non-Signaling Test as an example, first use the `DownloadTool`_ to download the generated phy_init_bin file to the testing product.

- Select ``DownloadTool`` from the ``Tool`` dropdown list to open the ``DownloadTool`` interface.
- Following the steps in `DownloadTool`_, flash the phy_init_bin file and the matching RF test firmware to ``flash``.
- The flash address for phy_init_bin is ``0x1fc000`` and the flash address for the RF test firmware {IDF_TARGET_RF_NON_SIGNALING_FIRMWARE_COPY} is {IDF_TARGET_RF_NON_SIGNALING_FIRMWARE_ADDRESS}.

.. note::

    For a signaling test, replace the existing phy_init_bin. See the documents in :doc:`RF Test Items <../rf_test_items/index>`.

.. figure:: ../../../_static/rf_test_tool/phyinit_download_start.png
    :align: center
    :scale: 80%

    Flash phy_init_bin File

6. Measure the output power with a Wi-Fi tester and check whether phy_init_bin takes effect.

- Open `EspRFTestTool`_.
- Select ``ChipType``, ``COM``, and ``BaudRate``, then click ``Open`` to open the serial port.
- Open the ``WiFi Test`` tab and select ``Test Mode``, ``Rate``, ``BandWidth``, and ``Channel``.
- Set ``Attenuation`` to 0 and ``Duty Cycle`` to 10%.
- With ``Certification EN`` unchecked, Phy init is not enabled. Click ``start`` to transmit packets; the measured power represents the initial performance of the module.
- With ``Certification EN`` checked, Phy init is enabled. Click ``start`` to transmit packets; the measured power represents the power performance for certification.
- phy_init_bin is flashed to ``0x1fc000`` by default. If the flash address changes, update it here.
- For Multiple Country, select the certification country code it contains in ``Certification Code``.

.. figure:: ../../../_static/rf_test_tool/powerlimittool_rf_test_setting.png
    :align: center
    :scale: 80%

    RF Test Configuration


.. only:: esp32

    Typical Average Output Power of {IDF_TARGET_NAME}
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

    .. list-table::
        :header-rows: 1
        :widths: 20 20
        :align: center

        * - Rates
          - Typical Average Output Power (dBm)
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

    Typical Average Output Power of {IDF_TARGET_NAME}
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

    .. list-table::
        :header-rows: 1
        :widths: 20 20
        :align: center

        * - Rates
          - Typical Average Output Power (dBm)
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

    Typical Average Output Power of {IDF_TARGET_NAME}
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

    .. list-table::
        :header-rows: 1
        :widths: 20 20
        :align: center

        * - Rates
          - Typical Average Output Power (dBm)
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

    Typical Average Output Power of {IDF_TARGET_NAME}
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

    .. list-table::
        :header-rows: 1
        :widths: 20 20
        :align: center

        * - Rates
          - Typical Average Output Power (dBm)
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

    Typical Average Output Power of {IDF_TARGET_NAME}
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

    .. list-table::
        :header-rows: 1
        :widths: 20 20
        :align: center

        * - Data Rate
          - Typical Average Output Power (dBm)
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

    Typical Average Output Power of {IDF_TARGET_NAME}
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

    .. list-table::
        :header-rows: 1
        :widths: 20 20
        :align: center

        * - Rates
          - Typical Average Output Power (dBm)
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

    Typical Average Output Power of {IDF_TARGET_NAME}
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

    .. list-table::
        :header-rows: 1
        :widths: 20 20
        :align: center

        * - Rates
          - Typical Average Output Power (dBm)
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

    Typical Average Output Power of {IDF_TARGET_NAME}
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

    .. list-table::
        :header-rows: 1
        :widths: 20 20
        :align: center

        * - Rates
          - Typical Average Output Power (dBm)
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

    Typical Average Output Power of {IDF_TARGET_NAME}
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

    .. list-table::
        :header-rows: 1
        :widths: 20 20
        :align: center

        * - Rates
          - 2.4G Typical Average Output Power (dBm)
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

        * - Rates
          - 5G Typical Average Output Power (dBm)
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




.. |ESP32 RF Non-Signaling Test Firmware| replace:: `ESP32 RF Non-Signaling Test Firmware <https://dl.espressif.com/RF/ESP32_RFTest_V191_482eb73_20230724.bin>`__
.. |ESP32-C2 RF Non-Signaling Test Firmware (26 MHz) or ESP32-C2 RF Non-Signaling Test Firmware (40 MHz)| replace:: `ESP32-C2 RF Non-Signaling Test Firmware (26 MHz) <https://dl.espressif.com/RF/ESP32-C2_RFTest_V203_26M_7a8831de_20240730.bin>`__ or `ESP32-C2 RF Non-Signaling Test Firmware (40 MHz) <https://dl.espressif.com/RF/ESP32-C2_RFTest_V203_40M_7a8831de_20240730.bin>`__
.. |ESP32-C3 RF Non-Signaling Test Firmware| replace:: `ESP32-C3 RF Non-Signaling Test Firmware <https://dl.espressif.com/RF/ESP32-C3_RFTest_V117_402fb258_20240902.bin>`__
.. |ESP32-C6 RF Non-Signaling Test Firmware| replace:: `ESP32-C6 RF Non-Signaling Test Firmware <https://dl.espressif.com/RF/ESP32-C6_RFTest_V106_d12e5a3_20250711.bin>`__
.. |ESP32-S2 RF Non-Signaling Test Firmware| replace:: `ESP32-S2 RF Non-Signaling Test Firmware <https://dl.espressif.com/RF/ESP32-S2_RFTest_V207_545e2ab_20230829.bin>`__
.. |ESP32-S3 RF Non-Signaling Test Firmware| replace:: `ESP32-S3 RF Non-Signaling Test Firmware <https://dl.espressif.com/RF/ESP32-S3_RFTest_V112_b7bc9b9_20240430.bin>`__
.. |ESP8266 RF Non-Signaling Test Firmware (26 MHz) or ESP8266 RF Non-Signaling Test Firmware (40 MHz)| replace:: `ESP8266 RF Non-Signaling Test Firmware (26 MHz) <https://dl.espressif.com/RF/ESP8266_RFTest_153_20231018_26M.bin>`__ or `ESP8266 RF Non-Signaling Test Firmware (40 MHz) <https://dl.espressif.com/RF/ESP8266_RFTest_153_20231020_40M.bin>`__
.. |ESP32-H2 RF Non-Signaling Test Firmware| replace:: `ESP32-H2 RF Non-Signaling Test Firmware <https://dl.espressif.com/RF/ESP32-H2_RFTest_V203_596642e_20250221.bin>`__

