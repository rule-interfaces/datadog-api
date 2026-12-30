public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMOperationUpdateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMOperationRequestAttributes
        public var id: String
        public let type: Datadog.RUMOperationUpdateRequestData.TypeValue

        public init(attributes: Datadog.RUMOperationRequestAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .operations
        }

        private init(attributes: Datadog.RUMOperationRequestAttributes, id: String, type: Datadog.RUMOperationUpdateRequestData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RUMOperationUpdateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMOperationUpdateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case operations
    }
}
