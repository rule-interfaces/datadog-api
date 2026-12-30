public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeverityModifierRuleResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SeverityModifierRuleDataResponse

        public init(data: Datadog.SeverityModifierRuleDataResponse) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindingCaseResponseArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.FindingCaseResponseData]

        public init(data: [Datadog.FindingCaseResponseData]) {
            self.data = data
        }
    }
}
