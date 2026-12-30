public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRetentionQuotaConfigUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public let mode: Datadog.RUMRetentionQuotaConfigUpdateAttributes.Mode
        public var custom: Datadog.RUMRetentionQuotaCustomConfig?

        public init(custom: Datadog.RUMRetentionQuotaCustomConfig? = nil) {
            self.custom = custom
            self.mode = .custom
        }

        private init(mode: Datadog.RUMRetentionQuotaConfigUpdateAttributes.Mode, custom: Datadog.RUMRetentionQuotaCustomConfig?) {
            self.mode = mode
            self.custom = custom
        }
    }
}

extension Datadog.RUMRetentionQuotaConfigUpdateAttributes.Mode {
    public var description: String { rawValue }
}

extension Datadog.RUMRetentionQuotaConfigUpdateAttributes {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}
