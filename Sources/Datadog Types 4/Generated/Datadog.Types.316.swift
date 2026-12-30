public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListConnectionsResponseDataAttributesConnectionsItemsJoin: Hashable, Sendable, JSON.Coded {
        public var attribute: String?
        public var type: String?

        public init(attribute: String? = nil, type: String? = nil) {
            self.attribute = attribute
            self.type = type
        }
    }
}
