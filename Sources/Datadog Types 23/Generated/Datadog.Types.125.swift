public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRemediationGroupResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RemediationGroupData
        public var included: [Datadog.FindingCaseResponseData]?

        public init(data: Datadog.RemediationGroupData, included: [Datadog.FindingCaseResponseData]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
