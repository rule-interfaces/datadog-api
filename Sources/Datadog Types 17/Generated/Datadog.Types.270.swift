public import Coder
public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_2
public import Datadog_Types_4
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListConnectionsResponseDataAttributesConnectionsItems: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: String?
        public var details: Datadog.ListConnectionsResponseDataAttributesConnectionsItemsDetails?
        public var fields: [Datadog.CreateConnectionRequestDataAttributesFieldsItems]?
        public var id: String?
        public var join: Datadog.ListConnectionsResponseDataAttributesConnectionsItemsJoin?
        public var metadata: [String: String]?
        public var name: String?
        public var type: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedBy: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            details: Datadog.ListConnectionsResponseDataAttributesConnectionsItemsDetails? = nil,
            fields: [Datadog.CreateConnectionRequestDataAttributesFieldsItems]? = nil,
            id: String? = nil,
            join: Datadog.ListConnectionsResponseDataAttributesConnectionsItemsJoin? = nil,
            metadata: [String: String]? = nil,
            name: String? = nil,
            type: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedBy: String? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.details = details
            self.fields = fields
            self.id = id
            self.join = join
            self.metadata = metadata
            self.name = name
            self.type = type
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
        }
    }
}
