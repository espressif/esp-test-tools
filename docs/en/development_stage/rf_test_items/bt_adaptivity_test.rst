Bluetooth Adaptivity Test
=================================

:link_to_translation:`zh_CN:[中文]`

During Classic Bluetooth adaptivity testing, when a device operates in frequency-hopping mode and its Bluetooth signal power spectral density (PSD) exceeds 10 dBm/MHz, it must meet specific parameter requirements to avoid interfering with other wireless devices.

.. note::

  - If the PSD of the device's Bluetooth signal is below 10 dBm/MHz, interference mitigation techniques (equivalent duty cycle ≤ 10%) may be used, eliminating the need for Bluetooth adaptivity testing.
  - If the PSD of the device's Bluetooth signal is above 10 dBm/MHz, a frequency-hopping-based listen before talk (LBT) mechanism may be selected for Bluetooth adaptivity testing.

Set Up the Test Environment
---------------------------

.. figure:: ../../../_static/rf_test_tool/ble_adaptive_connection.png
    :align: center
    :scale: 80%

    Test Environment Connection Diagram

- As shown in the figure above, connect two {IDF_TARGET_NAME} modules to separate serial communication boards, and connect them to the adaptivity test system using RF cables.

- One module serves as the companion device (Slave). After both the companion device and the device under test (Master) are powered on, they automatically establish a connection, after which testing can begin.

.. note::

    - The CHIP_EN pin of the device under test is pulled up by default. If it is not pulled up in the product design, manually connect CHIP_EN to the 3V3 pin.
    - Some serial communication boards have RXD and TXD internally swapped, so no crossover connection is required. Adjust the wiring according to the actual configuration.
    - {IDF_TARGET_NAME} supports power-on self-calibration. Therefore, connect the RF cable from the device under test to the test instrument before powering on the device for testing.

Flash Firmware
------------------

{IDF_TARGET_BT_ADAPTIVITY_FIRMWARE:default="Contact Espressif for the latest firmware"}

1. Open :ref:`download-tool`.

2. Set ``ChipType``, ``Com Port``, and ``Baud Rate``, click ``Open``, and select to download to ``Flash``.

3. Flash {IDF_TARGET_BT_ADAPTIVITY_FIRMWARE} to ``0x2000`` via ``UART``.

.. figure:: ../../../_static/rf_test_tool/bt_adaptivity_firmware.png
    :align: center
    :scale: 80%

    Firmware flashing diagram

Flash the corresponding firmware to both the Master and Slave devices to support automatic connection testing. After flashing is complete, proceed with the following steps to perform the test.

Start Testing
---------------------------

The current Bluetooth test firmware is preconfigured for connection and packet transmission testing. Adaptivity testing can begin once the devices are powered on and the connection is established.

