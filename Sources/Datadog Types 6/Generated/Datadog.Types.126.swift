public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJourneyListResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var entity: Datadog.ProductAnalyticsJourneyListResponseAttributes.Entity
        public var records: [JSON]
        public var totalCount: Int64

        public init(entity: Datadog.ProductAnalyticsJourneyListResponseAttributes.Entity, records: [JSON], totalCount: Int64) {
            self.entity = entity
            self.records = records
            self.totalCount = totalCount
        }
    }
}

extension Datadog.ProductAnalyticsJourneyListResponseAttributes.Entity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "session": .session
            case "user": .user
            case "account": .account
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .session: "session"
        case .user: "user"
        case .account: "account"
        case .other(let value): value
        }
    }
}

extension Datadog.ProductAnalyticsJourneyListResponseAttributes {
    public enum Entity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case session
        case user
        case account
        case other(String)
    }
}
