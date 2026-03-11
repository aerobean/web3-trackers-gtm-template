___INFO___

{
  "type": "TAG",
  "id": "web3_trackers",
  "version": 1,
  "securityGroups": [],
  "displayName": "Web3 Trackers — Wallet Attribution",
  "brand": {
    "id": "web3trackers",
    "displayName": "Web3 Trackers"
  },
  "description": "Track wallet connections and attribute on-chain conversions to marketing campaigns. Works with UTM parameters, referral codes, and custom tracking links.",
  "containerContexts": [
    "WEB"
  ]
}

___TEMPLATE_PARAMETERS___

[
  {
    "type": "TEXT",
    "name": "projectId",
    "displayName": "Project ID",
    "simpleValueType": true,
    "help": "Your Web3 Trackers project ID. Find it in your dashboard at web3trackers.com under Settings.",
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      }
    ]
  }
]

___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const injectScript = require('injectScript');
const log = require('logToConsole');
const queryPermission = require('queryPermission');

const url = 'https://www.web3trackers.com/pixel.js?id=' + data.projectId;

if (queryPermission('inject_script', url)) {
  injectScript(url, data.gtmOnSuccess, data.gtmOnFailure, url);
} else {
  log('Web3 Trackers: Permission denied for script injection');
  data.gtmOnFailure();
}

___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "inject_script",
        "vpiId": "inject_script"
      },
      "param": [
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://www.web3trackers.com/pixel.js*"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]

___TESTS___

// No tests needed for now
