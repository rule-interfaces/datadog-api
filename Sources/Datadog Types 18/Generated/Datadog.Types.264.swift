public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJourneySearchGraphFilter: Hashable, Sendable, JSON.Coded {
        public var name: Datadog.ProductAnalyticsJourneySearchGraphFilter.Name
        public var `operator`: String
        public var value: Int64
        public var target: Datadog.ProductAnalyticsJourneyTarget?

        public init(name: Datadog.ProductAnalyticsJourneySearchGraphFilter.Name, operator: String, value: Int64, target: Datadog.ProductAnalyticsJourneyTarget? = nil) {
            self.name = name
            self.`operator` = `operator`
            self.value = value
            self.target = target
        }
    }
}

extension Datadog.ProductAnalyticsJourneySearchGraphFilter.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "__dd.time_to_convert": .ddTimeToConvert
            case "__dd.session": .ddSession
            case "__dd.dropoff_rate": .ddDropoffRate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ddTimeToConvert: "__dd.time_to_convert"
        case .ddSession: "__dd.session"
        case .ddDropoffRate: "__dd.dropoff_rate"
        case .other(let value): value
        }
    }
}

extension Datadog.ProductAnalyticsJourneySearchGraphFilter {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ddTimeToConvert
        case ddSession
        case ddDropoffRate
        case other(String)
    }
}
