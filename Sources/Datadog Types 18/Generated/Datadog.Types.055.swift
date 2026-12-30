public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMPermanentRetentionFilterUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMPermanentRetentionFilterUpdateAttributes
        public var id: Datadog.RUMPermanentRetentionFilterUpdateData.Id
        public let type: Datadog.RUMPermanentRetentionFilterUpdateData.TypeValue

        public init(attributes: Datadog.RUMPermanentRetentionFilterUpdateAttributes, id: Datadog.RUMPermanentRetentionFilterUpdateData.Id) {
            self.attributes = attributes
            self.id = id
            self.type = .permanentRetentionFilters
        }

        private init(
            attributes: Datadog.RUMPermanentRetentionFilterUpdateAttributes,
            id: Datadog.RUMPermanentRetentionFilterUpdateData.Id,
            type: Datadog.RUMPermanentRetentionFilterUpdateData.TypeValue
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RUMPermanentRetentionFilterUpdateData.Id {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rum_apm_flat_sampling": .rumApmFlatSampling
            case "synthetics_sessions": .syntheticsSessions
            case "forced_replay_sessions": .forcedReplaySessions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rumApmFlatSampling: "rum_apm_flat_sampling"
        case .syntheticsSessions: "synthetics_sessions"
        case .forcedReplaySessions: "forced_replay_sessions"
        case .other(let value): value
        }
    }
}

extension Datadog.RUMPermanentRetentionFilterUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMPermanentRetentionFilterUpdateData {
    public enum Id: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rumApmFlatSampling
        case syntheticsSessions
        case forcedReplaySessions
        case other(String)
    }
}

extension Datadog.RUMPermanentRetentionFilterUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case permanentRetentionFilters = "permanent_retention_filters"
    }
}
