public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_20
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchRemediationGroupsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.RemediationGroupData]
        public var meta: Datadog.RemediationGroupsMeta
        public var included: [Datadog.FindingCaseResponseData]?

        public init(data: [Datadog.RemediationGroupData], meta: Datadog.RemediationGroupsMeta, included: [Datadog.FindingCaseResponseData]? = nil) {
            self.data = data
            self.meta = meta
            self.included = included
        }
    }
}
