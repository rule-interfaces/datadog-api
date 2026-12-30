public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemApiPayloadData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ItemApiPayloadData.TypeValue
        public var attributes: Datadog.ItemApiPayloadDataAttributes?
        public var id: String?

        public init(attributes: Datadog.ItemApiPayloadDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .items
        }

        private init(type: Datadog.ItemApiPayloadData.TypeValue, attributes: Datadog.ItemApiPayloadDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.ItemApiPayloadData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ItemApiPayloadData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case items
    }
}
