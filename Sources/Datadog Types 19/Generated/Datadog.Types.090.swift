public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFlakyTestsRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.UpdateFlakyTestsRequestAttributes
        public let type: Datadog.UpdateFlakyTestsRequestData.TypeValue

        public init(attributes: Datadog.UpdateFlakyTestsRequestAttributes) {
            self.attributes = attributes
            self.type = .updateFlakyTestStateRequest
        }

        private init(attributes: Datadog.UpdateFlakyTestsRequestAttributes, type: Datadog.UpdateFlakyTestsRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.UpdateFlakyTestsRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpdateFlakyTestsRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateFlakyTestStateRequest = "update_flaky_test_state_request"
    }
}
