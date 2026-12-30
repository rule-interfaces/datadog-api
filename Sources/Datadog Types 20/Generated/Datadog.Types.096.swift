public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateConnectionRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CreateConnectionRequestData.TypeValue
        public var attributes: Datadog.CreateConnectionRequestDataAttributes?
        public var id: String?

        public init(attributes: Datadog.CreateConnectionRequestDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .connectionId
        }

        private init(type: Datadog.CreateConnectionRequestData.TypeValue, attributes: Datadog.CreateConnectionRequestDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.CreateConnectionRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateConnectionRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectionId = "connection_id"
    }
}
