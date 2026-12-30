public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateConnectionRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var joinAttribute: String
        public var joinType: String
        public var type: String
        public var details: Datadog.ListConnectionsResponseDataAttributesConnectionsItemsDetails?
        public var fields: [Datadog.CreateConnectionRequestDataAttributesFieldsItems]?
        public var metadata: [String: String]?
        public var name: String?

        public init(
            joinAttribute: String,
            joinType: String,
            type: String,
            details: Datadog.ListConnectionsResponseDataAttributesConnectionsItemsDetails? = nil,
            fields: [Datadog.CreateConnectionRequestDataAttributesFieldsItems]? = nil,
            metadata: [String: String]? = nil,
            name: String? = nil
        ) {
            self.joinAttribute = joinAttribute
            self.joinType = joinType
            self.type = type
            self.details = details
            self.fields = fields
            self.metadata = metadata
            self.name = name
        }
    }
}
