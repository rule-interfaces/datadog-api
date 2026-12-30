public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_16
public import JSON

extension Datadog {
    public enum ListEntityCatalogResponseIncludedItem: Hashable, Sendable, JSON.Coded {
        indirect case entityResponseIncludedSchema(Datadog.EntityResponseIncludedSchema)
        indirect case entityResponseIncludedRawSchema(Datadog.EntityResponseIncludedRawSchema)
        indirect case entityResponseIncludedRelatedEntity(Datadog.EntityResponseIncludedRelatedEntity)
        indirect case entityResponseIncludedOncall(Datadog.EntityResponseIncludedOncall)
        indirect case entityResponseIncludedIncident(Datadog.EntityResponseIncludedIncident)
        case other(JSON)
    }
}

extension Datadog.ListEntityCatalogResponseIncludedItem {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("schema") { return .entityResponseIncludedSchema(try Datadog.EntityResponseIncludedSchema.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("rawSchema") { return .entityResponseIncludedRawSchema(try Datadog.EntityResponseIncludedRawSchema.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("relatedEntity") { return .entityResponseIncludedRelatedEntity(try Datadog.EntityResponseIncludedRelatedEntity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("oncall") { return .entityResponseIncludedOncall(try Datadog.EntityResponseIncludedOncall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("incident") { return .entityResponseIncludedIncident(try Datadog.EntityResponseIncludedIncident.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .entityResponseIncludedSchema(let value): try Datadog.EntityResponseIncludedSchema.coder.json(value)
                case .entityResponseIncludedRawSchema(let value): try Datadog.EntityResponseIncludedRawSchema.coder.json(value)
                case .entityResponseIncludedRelatedEntity(let value): try Datadog.EntityResponseIncludedRelatedEntity.coder.json(value)
                case .entityResponseIncludedOncall(let value): try Datadog.EntityResponseIncludedOncall.coder.json(value)
                case .entityResponseIncludedIncident(let value): try Datadog.EntityResponseIncludedIncident.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
