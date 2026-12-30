import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleQueryPayload: Hashable, Sendable, JSON.Coded {
        @Named("expectedResult")
        public var expectedResult: Bool?
        public var index: Int64?
        public var payload: Datadog.SecurityMonitoringRuleQueryPayloadData?

        public init(expectedResult: Bool? = nil, index: Int64? = nil, payload: Datadog.SecurityMonitoringRuleQueryPayloadData? = nil) {
            self.expectedResult = expectedResult
            self.index = index
            self.payload = payload
        }
    }
}
