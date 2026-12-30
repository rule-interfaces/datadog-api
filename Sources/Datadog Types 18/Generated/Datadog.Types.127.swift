import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMPermanentRetentionFilterData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.RUMPermanentRetentionFilterData.TypeValue.permanentRetentionFilters)
        public let type: Datadog.RUMPermanentRetentionFilterData.TypeValue
        public var attributes: Datadog.RUMPermanentRetentionFilterAttributes?
        public var id: Datadog.RUMPermanentRetentionFilterData.Id?

        public init(attributes: Datadog.RUMPermanentRetentionFilterAttributes? = nil, id: Datadog.RUMPermanentRetentionFilterData.Id? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .permanentRetentionFilters
        }

        private init(type: Datadog.RUMPermanentRetentionFilterData.TypeValue, attributes: Datadog.RUMPermanentRetentionFilterAttributes?, id: Datadog.RUMPermanentRetentionFilterData.Id?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.RUMPermanentRetentionFilterData.Id {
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

extension Datadog.RUMPermanentRetentionFilterData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMPermanentRetentionFilterData {
    public enum Id: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rumApmFlatSampling
        case syntheticsSessions
        case forcedReplaySessions
        case other(String)
    }
}

extension Datadog.RUMPermanentRetentionFilterData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case permanentRetentionFilters = "permanent_retention_filters"
    }
}
