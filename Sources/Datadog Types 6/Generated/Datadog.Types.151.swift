public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRetentionQuotaCustomConfig: Hashable, Sendable, JSON.Coded {
        public var dailyResetTime: String
        public var dailyResetTimezone: String
        public var quotaReachedAction: Datadog.RUMRetentionQuotaCustomConfig.QuotaReachedAction
        public var sessionLimit: Int64
        public let windowType: Datadog.RUMRetentionQuotaCustomConfig.WindowType

        public init(dailyResetTime: String, dailyResetTimezone: String, quotaReachedAction: Datadog.RUMRetentionQuotaCustomConfig.QuotaReachedAction, sessionLimit: Int64) {
            self.dailyResetTime = dailyResetTime
            self.dailyResetTimezone = dailyResetTimezone
            self.quotaReachedAction = quotaReachedAction
            self.sessionLimit = sessionLimit
            self.windowType = .daily
        }

        private init(
            dailyResetTime: String,
            dailyResetTimezone: String,
            quotaReachedAction: Datadog.RUMRetentionQuotaCustomConfig.QuotaReachedAction,
            sessionLimit: Int64,
            windowType: Datadog.RUMRetentionQuotaCustomConfig.WindowType
        ) {
            self.dailyResetTime = dailyResetTime
            self.dailyResetTimezone = dailyResetTimezone
            self.quotaReachedAction = quotaReachedAction
            self.sessionLimit = sessionLimit
            self.windowType = windowType
        }
    }
}

extension Datadog.RUMRetentionQuotaCustomConfig.QuotaReachedAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "stop": .stop
            case "slowdown": .slowdown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stop: "stop"
        case .slowdown: "slowdown"
        case .other(let value): value
        }
    }
}

extension Datadog.RUMRetentionQuotaCustomConfig.WindowType {
    public var description: String { rawValue }
}

extension Datadog.RUMRetentionQuotaCustomConfig {
    public enum QuotaReachedAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stop
        case slowdown
        case other(String)
    }
}

extension Datadog.RUMRetentionQuotaCustomConfig {
    public enum WindowType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case daily
    }
}
