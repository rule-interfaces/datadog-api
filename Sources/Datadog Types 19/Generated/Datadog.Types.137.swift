public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeverityOverrideRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var severity: Datadog.SeverityOverrideAttributes

        public init(severity: Datadog.SeverityOverrideAttributes) {
            self.severity = severity
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeverityOverrideRequestDataRelationships: Hashable, Sendable, JSON.Coded {
        public var findings: Datadog.Findings

        public init(findings: Datadog.Findings) {
            self.findings = findings
        }
    }
}
