public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventSystemAttributes: Hashable, Sendable, JSON.Coded {
        public var category: Datadog.EventSystemAttributes.Category?
        public var id: String?
        public var integrationId: String?
        public var sourceId: Int64?
        public var uid: String?

        public init(category: Datadog.EventSystemAttributes.Category? = nil, id: String? = nil, integrationId: String? = nil, sourceId: Int64? = nil, uid: String? = nil) {
            self.category = category
            self.id = id
            self.integrationId = integrationId
            self.sourceId = sourceId
            self.uid = uid
        }
    }
}

extension Datadog.EventSystemAttributes.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "change": .change
            case "alert": .alert
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .change: "change"
        case .alert: "alert"
        case .other(let value): value
        }
    }
}

extension Datadog.EventSystemAttributes {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case change
        case alert
        case other(String)
    }
}
