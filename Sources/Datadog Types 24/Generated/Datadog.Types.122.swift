public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMOperationCreateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMOperationRequestAttributes
        public let type: Datadog.RUMOperationCreateRequestData.TypeValue

        public init(attributes: Datadog.RUMOperationRequestAttributes) {
            self.attributes = attributes
            self.type = .operations
        }

        private init(attributes: Datadog.RUMOperationRequestAttributes, type: Datadog.RUMOperationCreateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.RUMOperationCreateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMOperationCreateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case operations
    }
}
