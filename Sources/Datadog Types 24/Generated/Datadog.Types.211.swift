public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMOperationResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMOperationResponseAttributes
        public var id: String
        public let type: Datadog.RUMOperationResponseData.TypeValue

        public init(attributes: Datadog.RUMOperationResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .operations
        }

        private init(attributes: Datadog.RUMOperationResponseAttributes, id: String, type: Datadog.RUMOperationResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RUMOperationResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMOperationResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case operations
    }
}
