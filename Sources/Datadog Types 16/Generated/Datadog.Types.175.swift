public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateServiceNowTicketRequestDataRelationships: Hashable, Sendable, JSON.Coded {
        public var findings: Datadog.Findings
        public var integrationTemplate: Datadog.CaseManagementIntegrationTemplate?
        public var project: Datadog.CaseManagementProject?

        public init(findings: Datadog.Findings, integrationTemplate: Datadog.CaseManagementIntegrationTemplate? = nil, project: Datadog.CaseManagementProject? = nil) {
            self.findings = findings
            self.integrationTemplate = integrationTemplate
            self.project = project
        }
    }
}
