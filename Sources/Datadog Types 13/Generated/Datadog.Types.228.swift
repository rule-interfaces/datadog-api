public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct RemediationGroupCaseRelationship: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RemediationGroupCaseRelationshipData?

        public init(data: Datadog.RemediationGroupCaseRelationshipData? = nil) {
            self.data = data
        }
    }
}
