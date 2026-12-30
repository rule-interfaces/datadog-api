public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutionPolicyCreateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ExecutionPolicyWriteAttributes
        public let type: Datadog.ExecutionPolicyCreateRequestData.TypeValue

        public init(attributes: Datadog.ExecutionPolicyWriteAttributes) {
            self.attributes = attributes
            self.type = .executionPolicy
        }

        private init(attributes: Datadog.ExecutionPolicyWriteAttributes, type: Datadog.ExecutionPolicyCreateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ExecutionPolicyCreateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExecutionPolicyCreateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case executionPolicy = "execution_policy"
    }
}
