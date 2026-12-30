public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateConnectionRequestData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.UpdateConnectionRequestData.TypeValue
        public var attributes: Datadog.UpdateConnectionRequestDataAttributes?

        public init(id: String, attributes: Datadog.UpdateConnectionRequestDataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .connectionId
        }

        private init(id: String, type: Datadog.UpdateConnectionRequestData.TypeValue, attributes: Datadog.UpdateConnectionRequestDataAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.UpdateConnectionRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpdateConnectionRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectionId = "connection_id"
    }
}
