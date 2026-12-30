public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventPayload: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.EventPayloadAttributes
        public var category: Datadog.EventPayload.Category
        public var title: String
        public var aggregationKey: String?
        public var host: String?
        public var integrationId: String?
        public var message: String?
        public var tags: [String]?
        public var timestamp: String?

        public init(
            attributes: Datadog.EventPayloadAttributes,
            category: Datadog.EventPayload.Category,
            title: String,
            aggregationKey: String? = nil,
            host: String? = nil,
            integrationId: String? = nil,
            message: String? = nil,
            tags: [String]? = nil,
            timestamp: String? = nil
        ) {
            self.attributes = attributes
            self.category = category
            self.title = title
            self.aggregationKey = aggregationKey
            self.host = host
            self.integrationId = integrationId
            self.message = message
            self.tags = tags
            self.timestamp = timestamp
        }
    }
}

extension Datadog.EventPayload.Category {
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

extension Datadog.EventPayload {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case change
        case alert
        case other(String)
    }
}
