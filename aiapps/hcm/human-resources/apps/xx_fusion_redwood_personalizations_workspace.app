{
  "_comment": "Copyright © 2026, Oracle and/or its affiliates. ** Licensed under the Universal Permissive License (UPL), Version 1.0  as shown at oss.oracle.com/licenses/upl",
  "id": "300100741038504",
  "name": "Fusion Redwood Personalizations Workspace",
  "internalName": "Fusion Redwood Personalizations Workspace",
  "code": "XX_FUSION_REDWOOD_PERSONALIZATIONS_WORKSPACE",
  "internalDescription": "Explore published Fusion Redwood personalizations through pillar-specific panels, personalization summaries, and Ask Oracle queries. Drill down from modules to pages, Business Rules, and Page Property configurations.",
  "status": "PUBLISHED",
  "version": 1,
  "specification": {
    "applicationMetadata": {
      "title": "Fusion Redwood Personalizations Workspace",
      "enableFileUpload": false,
      "initiallyHideAgentPanelIfEmpty": false,
      "pagePattern": "swimlanesPattern",
      "pageConfig": {
        "layout": "1",
        "agentContainers": [
          {
            "id": "personalization-prime-scm",
            "title": "SCM",
            "agents": [
              "personalization_prime"
            ],
            "panelId": "site_scm_extension",
            "initDisplayPromptOverride": "Render the prepared alphabetical module table with columns Module, Business Rules and Page Properties. Preserve derived names, counts, warnings, and every compact drillDownAction exactly. Module, page, rule and property selections display current source evidence. Do not invent name mappings or page associations. Keep unresolved business rules accessible. Do not add table headings, Notes, outbound communications or write actions.",
            "initDisplayWidgetListOverride": [
              "ORA_LAYOUT_CARD",
              "ORA_LAYOUT_MULTIRECORD"
            ]
          },
          {
            "id": "personalization-prime",
            "title": "HCM",
            "agents": [
              "personalization_prime"
            ],
            "panelId": "site_hcm_extension",
            "initDisplayPromptOverride": "Render the prepared alphabetical module table with columns Module, Business Rules and Page Properties. Preserve derived names, counts, warnings, and every compact drillDownAction exactly. Module, page, rule and property selections display current source evidence. Do not invent name mappings or page associations. Keep unresolved business rules accessible. Do not add table headings, Notes, outbound communications or write actions.",
            "initDisplayWidgetListOverride": [
              "ORA_LAYOUT_CARD",
              "ORA_LAYOUT_MULTIRECORD"
            ]
          }
        ],
        "firstLane": [
          "personalization-prime",
          "personalization-prime-scm"
        ],
        "secondLane": []
      },
      "agents": {
        "personalization_prime": {
          "agent": "XX_FUSION_REDWOOD_PERSONALIZATIONS",
          "includeInSummary": false,
          "includeInActions": false,
          "includeInCommunications": false,
          "name": "Fusion Redwood Personalizations Workflow",
          "displayPrompt": "Render the prepared alphabetical module table with columns Module, Business Rules and Page Properties. Preserve derived names, counts, warnings, and every compact drillDownAction exactly. Module, page, rule and property selections display current source evidence. Do not invent name mappings or page associations. Keep unresolved business rules accessible. Do not add table headings, Notes, outbound communications or write actions.",
          "useDraftWorkflowWhileDeveloping": false,
          "displayWidgetList": [
            "ORA_LAYOUT_CARD",
            "ORA_LAYOUT_MULTIRECORD"
          ],
          "description": "Inspect published personalizations for the selected extension. Show module-level Business Rule and Page Property counts, associate rules with consuming pages using explicit layout references, and provide configuration drilldowns and source-grounded answers.",
          "summaryPrompt": ""
        },
        "personalization_prime_summary_query": {
          "agent": "XX_FUSION_REDWOOD_PERSONALIZATIONS_SUMMARY_QUERY",
          "includeInSummary": false,
          "includeInActions": false,
          "includeInCommunications": false,
          "name": "Redwood Personalizations Summary and Query Workflow",
          "description": "Summarize published personalization counts by pillar and route Ask Oracle questions to the published personalization workflow. Resolve scope from the question or request clarification, and preserve incomplete-data and missing-extension results.",
          "useDraftWorkflowWhileDeveloping": false
        }
      },
      "communications": [],
      "actions": [
        {
          "id": "942a80d3-7eca-4b8b-b77b-3dad128837c3",
          "code": "viewModuleDetails",
          "displayName": "Explore Module",
          "description": "",
          "events": {
            "onInvoke": [
              {
                "id": "76c5fbff-b4bc-48ac-8593-14fc331a620a",
                "type": "agentCommand",
                "params": {
                  "sendPayloadAsContext": true,
                  "doNotAutoRefresh": true
                }
              }
            ]
          }
        },
        {
          "id": "8f1e3fdf-af6d-4a08-9fc7-d656d1016166",
          "code": "viewBusinessRuleDetails",
          "displayName": "View Business Rule",
          "description": "",
          "events": {
            "onInvoke": [
              {
                "id": "070ef087-9234-475e-88f8-f87226639e23",
                "type": "agentCommand",
                "params": {
                  "sendPayloadAsContext": true,
                  "doNotAutoRefresh": true
                }
              }
            ]
          }
        },
        {
          "id": "31046a66-5719-4cb9-954f-89e9da4c37c0",
          "code": "viewPagePropertyDetails",
          "displayName": "View Page Property",
          "description": "",
          "events": {
            "onInvoke": [
              {
                "id": "31bd905d-5c8e-48ea-8755-1b5b04225bef",
                "type": "agentCommand",
                "params": {
                  "sendPayloadAsContext": true,
                  "doNotAutoRefresh": true
                }
              }
            ]
          }
        },
        {
          "id": "3217983f-588d-4bd1-be2e-a502e3c804d8",
          "code": "viewPageProperties",
          "displayName": "View Page Properties",
          "description": "",
          "events": {
            "onInvoke": [
              {
                "id": "6de02f60-c7f9-441d-bcdf-51c7030f9d28",
                "type": "agentCommand",
                "params": {
                  "sendPayloadAsContext": true,
                  "doNotAutoRefresh": true
                }
              }
            ]
          }
        },
        {
          "id": "b5fc7836-66cb-4723-897d-d2b99af68b48",
          "code": "viewPagePersonalizations",
          "displayName": "View Page Personalizations",
          "description": "",
          "events": {
            "onInvoke": [
              {
                "id": "00763b57-9579-4be1-aa19-185f8549d3b3",
                "type": "agentCommand",
                "params": {
                  "sendPayloadAsContext": true,
                  "doNotAutoRefresh": true
                }
              }
            ]
          }
        }
      ],
      "subTitle": "Published business rules and page-property assignments",
      "starterQueries": [
        {
          "id": "hcm-personalizations",
          "displayName": "HCM Extensions",
          "queries": [
            {
              "id": "module-counts",
              "text": "Show published HCM personalization counts by module."
            },
            {
              "id": "business-rules",
              "text": "Which modules contain configured business rules?"
            },
            {
              "id": "page-properties",
              "text": "Show page-property assignment counts by module."
            }
          ]
        }
      ],
      "queryAgent": "XX_FUSION_REDWOOD_PERSONALIZATIONS_SUMMARY_QUERY",
      "queryContext": "",
      "summary": {
        "agentCode": "XX_FUSION_REDWOOD_PERSONALIZATIONS_SUMMARY_QUERY"
      },
      "askOracleMode": "dedicatedQueryAgent",
      "enableEmailAttachments": false
    }
  }
}
