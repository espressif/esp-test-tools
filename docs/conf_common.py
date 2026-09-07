from esp_docs.conf_docs import *  # noqa: F403,F401

languages = ['en', 'zh_CN']
idf_targets = ['esp8266', 'esp32', 'esp32c2', 'esp32c3', 'esp32c6', 'esp32s2', 'esp32s3', 'esp32h2', 'esp32c5', 'esp32c61', 'esp32p4', 'esp32s31', 'esp32h21', 'esp32h4']

BLE_ADA_DOCS = ['development_stage/rf_test_items/ble_adaptivity_test.rst']

BT_DOCS = ['development_stage/rf_test_items/bt_ble_non_signaling_test.rst',
            'development_stage/rf_test_items/ble_blocking_test.rst',
            'development_stage/rf_test_items/ble_dtm_test.rst']

WIFI_DOCS = ['development_stage/rf_test_items/wifi_adaptivity_test.rst',
             'development_stage/rf_test_items/wifi_blocking_test.rst',
             'development_stage/rf_test_items/wifi_non_signaling_test.rst',
             'development_stage/rf_test_items/wifi_signaling_test.rst']

ZIGBEE_DOCS = ['development_stage/rf_test_items/zigbee_non_signaling_test.rst']

WFA_DOCS = ['development_stage/wfa_certification_test/wfa_certification_test.rst',
            'faq/wfa_certification_test_faq.rst']

MATTER_DOCS = ['production_stage/tools/matter_qr_code_generator.rst']

DOWNLOAD_DOCS = ['production_stage/tools/flash_download_tool.rst',
                 'faq/flash_download_tool_faq.rst']

PRODUCT_DOCS = ['production_stage/tools/esp_production_testing_guide.rst',
                'faq/esp_production_testing_guide_faq.rst',]

COMMON_DOCS = [
    'development_stage/index.rst',
    'development_stage/rf_test_certification/index.rst',
    'development_stage/rf_test_guide/rf_test_guide.rst',
    'development_stage/rf_test_items/index.rst',
    'development_stage/rf_test_certification/ce_certification.rst',
    'development_stage/rf_test_certification/fcc_certification.rst',
    'development_stage/rf_test_certification/srrc_certification.rst',
    'production_stage/index.rst',
    'production_stage/instructions/test_fixture_mfg_inst.rst',
    'faq/rf_testing_faq.rst',
]

# ESP8266_DOCS = WIFI_DOCS + PRODUCT_DOCS
ESP8266_DOCS = (
    [
    'development_stage/rf_test_items/wifi_adaptivity_test.rst',
    'development_stage/rf_test_items/wifi_blocking_test.rst',
    'development_stage/rf_test_items/wifi_non_signaling_test.rst'
    ]
    + PRODUCT_DOCS
    + DOWNLOAD_DOCS
    + COMMON_DOCS
)

ESP32_DOCS = WIFI_DOCS + BT_DOCS + WFA_DOCS + MATTER_DOCS + PRODUCT_DOCS + DOWNLOAD_DOCS + COMMON_DOCS
ESP32C2_DOCS = WIFI_DOCS + BLE_ADA_DOCS + BT_DOCS + WFA_DOCS + MATTER_DOCS + PRODUCT_DOCS + DOWNLOAD_DOCS + COMMON_DOCS
ESP32C3_DOCS = WIFI_DOCS + BLE_ADA_DOCS + BT_DOCS + WFA_DOCS + MATTER_DOCS + PRODUCT_DOCS + DOWNLOAD_DOCS + COMMON_DOCS
ESP32C6_DOCS = WIFI_DOCS + BLE_ADA_DOCS + BT_DOCS + ZIGBEE_DOCS + WFA_DOCS + MATTER_DOCS + PRODUCT_DOCS + DOWNLOAD_DOCS + COMMON_DOCS
ESP32S2_DOCS = WIFI_DOCS + PRODUCT_DOCS + DOWNLOAD_DOCS + COMMON_DOCS
ESP32S3_DOCS = WIFI_DOCS + BLE_ADA_DOCS + BT_DOCS + WFA_DOCS + MATTER_DOCS + PRODUCT_DOCS + DOWNLOAD_DOCS + COMMON_DOCS
ESP32H2_DOCS = BLE_ADA_DOCS + BT_DOCS + ZIGBEE_DOCS + MATTER_DOCS + DOWNLOAD_DOCS + COMMON_DOCS
ESP32C5_DOCS = WIFI_DOCS + BLE_ADA_DOCS + BT_DOCS + ZIGBEE_DOCS + WFA_DOCS + MATTER_DOCS + PRODUCT_DOCS + DOWNLOAD_DOCS + COMMON_DOCS
ESP32C61_DOCS = WIFI_DOCS + BLE_ADA_DOCS + BT_DOCS + WFA_DOCS + MATTER_DOCS + PRODUCT_DOCS + DOWNLOAD_DOCS + COMMON_DOCS
ESP32P4_DOCS = DOWNLOAD_DOCS
ESP32S31_DOCS = (
    ['development_stage/rf_test_items/bt_adaptivity_test.rst']
    + WIFI_DOCS + BLE_ADA_DOCS + BT_DOCS + ZIGBEE_DOCS + WFA_DOCS + MATTER_DOCS + PRODUCT_DOCS + DOWNLOAD_DOCS + COMMON_DOCS
    )
ESP32H21_DOCS = BLE_ADA_DOCS + BT_DOCS + ZIGBEE_DOCS + MATTER_DOCS + DOWNLOAD_DOCS + COMMON_DOCS
ESP32H4_DOCS = BLE_ADA_DOCS + BT_DOCS + ZIGBEE_DOCS + MATTER_DOCS + DOWNLOAD_DOCS + COMMON_DOCS

conditional_include_dict = {'esp8266':ESP8266_DOCS,
                            'esp32':ESP32_DOCS,
                            'esp32c2':ESP32C2_DOCS,
                            'esp32c3':ESP32C3_DOCS,
                            'esp32c6':ESP32C6_DOCS,
                            'esp32s2':ESP32S2_DOCS,
                            'esp32s3':ESP32S3_DOCS,
                            'esp32h2':ESP32H2_DOCS,
                            'esp32c5':ESP32C5_DOCS,
                            'esp32c61':ESP32C61_DOCS,
                            'esp32p4':ESP32P4_DOCS,
                            'esp32s31':ESP32S31_DOCS,
                            'esp32h21':ESP32H21_DOCS,
                            'esp32h4':ESP32H4_DOCS,
                            }

# for target in conditional_include_dict:
#     docs = conditional_include_dict[target]
#     conditional_include_dict[target] = list(dict.fromkeys(COMMON_DOCS + docs))

extensions += ['sphinx_copybutton',
               'sphinxcontrib.wavedrom',
               'linuxdoc.rstFlatTable',
               'esp_docs.esp_extensions.dummy_build_system',
               ]

# link roles config
github_repo = 'espressif/esp-test-tools'

# context used by sphinx_idf_theme
html_context['github_user'] = 'espressif'
html_context['github_repo'] = 'esp-test-tools'

html_static_path = ['../_static']

# Extra options required by sphinx_idf_theme
project_slug = 'esp-test-tools'

# Contains info used for constructing target and version selector
# Can also be hosted externally, see esp-idf for example
versions_url = './_static/js/docs_version.js'

# Final PDF filename will contains target and version
pdf_file_prefix = u'esp-test-tools'

# Add Tracking id for Google Analytics
google_analytics_id = ''

project_homepage = 'https://github.com/espressif/esp-test-tools'

# --- Customized LaTeX configurations ----------------

# Customized titlepage
titlepage = ''
with open('../_static/titlepage.tex') as f:
    titlepage = f.read()

preamble_extra = r'''
% ToC
\makeatletter
\renewcommand{\l@section}[2]{\vspace{14pt}\@dottedtocline{2}{0pt}{30pt}{\LARGE\bfseries\textcolor{LochmaraColor}{#1}}{#2}}
\renewcommand{\l@subsection}[2]{\@dottedtocline{2}{0pt}{30pt}{\textcolor{LochmaraColor}{#1}}{#2}}
\renewcommand{\@dotsep}{10000}
\makeatother

% Line spacing
\linespread{1.3}

% Make text left-aligned
\raggedright
'''

# LaTeX Figure alignment
latex_elements['figure_align'] = 'H'

# Remove empty pages after ToC and end of chapter
latex_elements['extraclassoptions'] = 'openany,oneside'

# Use customized titlepage with version number
latex_elements['maketitle'] = titlepage

# Set document class
latex_docclass = {
    'howto': 'article',
    'manual': 'article',
}

# Start a document from Section instead of Chapter
latex_toplevel_sectioning = 'section'

# Set the path of the logo \sphinxlogo used in the titlepage
latex_logo = '../_static/esp-logo-standard-vertical.pdf'

# Callback function for user setup that needs be done after `config-init`-event
# config.idf_target is not available at the initial config stage
def conf_setup(app, config):
    config.add_warnings_content = (
        f'This document is not updated for {config.idf_target.upper()} yet, so some of the content may not be correct.'
    )

    add_warnings_file = f'{app.confdir}/../docs_not_updated/{config.idf_target}.txt'

    # if config.idf_target in QEMU_TARGETS:
    #     app.tags.add('TARGET_SUPPORT_QEMU')

    try:
        with open(add_warnings_file) as warning_file:
            config.add_warnings_pages = warning_file.read().splitlines()
    except FileNotFoundError:
        # Not for all target
        pass

    config.html_baseurl = f'https://docs.espressif.com/projects/esp-test-tools/{config.language}/latest/{config.idf_target}'

user_setup_callback = conf_setup