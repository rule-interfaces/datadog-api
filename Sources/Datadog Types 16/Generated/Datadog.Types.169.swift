public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DetachCaseRequestDataRelationships: Hashable, Sendable, JSON.Coded {
        public var findings: Datadog.Findings

        public init(findings: Datadog.Findings) {
            self.findings = findings
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachCaseRequestDataRelationships: Hashable, Sendable, JSON.Coded {
        public var findings: Datadog.Findings

        public init(findings: Datadog.Findings) {
            self.findings = findings
        }
    }
}
