public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct ExperimentsEVSIContext: Hashable, Sendable, JSON.Coded {
        public var horizonDays: Double
        public var lookbackDays: Int64
        public var elapsedDays: Double?
        public var horizonExposures: Double?
        public var lookbackExposures: Int64?
        public var totalExposures: Int64?
        public var unavailableReason: Datadog.ExperimentsEVSIContext.UnavailableReason?
        public var usableTrafficDays: Int64?

        public init(
            horizonDays: Double,
            lookbackDays: Int64,
            elapsedDays: Double? = nil,
            horizonExposures: Double? = nil,
            lookbackExposures: Int64? = nil,
            totalExposures: Int64? = nil,
            unavailableReason: Datadog.ExperimentsEVSIContext.UnavailableReason? = nil,
            usableTrafficDays: Int64? = nil
        ) {
            self.horizonDays = horizonDays
            self.lookbackDays = lookbackDays
            self.elapsedDays = elapsedDays
            self.horizonExposures = horizonExposures
            self.lookbackExposures = lookbackExposures
            self.totalExposures = totalExposures
            self.unavailableReason = unavailableReason
            self.usableTrafficDays = usableTrafficDays
        }
    }
}

extension Datadog.ExperimentsEVSIContext.UnavailableReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "traffic_unavailable": .trafficUnavailable
            case "insufficient_complete_days": .insufficientCompleteDays
            case "no_total_exposures": .noTotalExposures
            case "no_lookback_exposures": .noLookbackExposures
            case "invalid_traffic": .invalidTraffic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trafficUnavailable: "traffic_unavailable"
        case .insufficientCompleteDays: "insufficient_complete_days"
        case .noTotalExposures: "no_total_exposures"
        case .noLookbackExposures: "no_lookback_exposures"
        case .invalidTraffic: "invalid_traffic"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsEVSIContext {
    public enum UnavailableReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trafficUnavailable
        case insufficientCompleteDays
        case noTotalExposures
        case noLookbackExposures
        case invalidTraffic
        case other(String)
    }
}
