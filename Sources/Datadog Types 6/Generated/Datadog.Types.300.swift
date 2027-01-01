public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMProductAnalyticsRetentionScale: Hashable, Sendable, JSON.Coded {
        public var lastModifiedAt: Int64?
        public var state: Datadog.RUMProductAnalyticsRetentionScale.State?

        public init(lastModifiedAt: Int64? = nil, state: Datadog.RUMProductAnalyticsRetentionScale.State? = nil) {
            self.lastModifiedAt = lastModifiedAt
            self.state = state
        }
    }
}

extension Datadog.RUMProductAnalyticsRetentionScale.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MAX": .max
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .max: "MAX"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Datadog.RUMProductAnalyticsRetentionScale {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case max
        case none
        case other(String)
    }
}
