public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringContentPackStateMeta: Hashable, Sendable, JSON.Coded {
        public var cloudSiemIndexIncorrect: Bool
        public var sku: Datadog.SecurityMonitoringContentPackStateMeta.Sku
        public var retentionMonths: Int32?

        public init(cloudSiemIndexIncorrect: Bool, sku: Datadog.SecurityMonitoringContentPackStateMeta.Sku, retentionMonths: Int32? = nil) {
            self.cloudSiemIndexIncorrect = cloudSiemIndexIncorrect
            self.sku = sku
            self.retentionMonths = retentionMonths
        }
    }
}

extension Datadog.SecurityMonitoringContentPackStateMeta.Sku {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "per_gb_analyzed": .perGbAnalyzed
            case "per_event_in_siem_index_2023": .perEventInSiemIndex2023
            case "add_on_2024": .addOn2024
            case "standalone_indexed": .standaloneIndexed
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .perGbAnalyzed: "per_gb_analyzed"
        case .perEventInSiemIndex2023: "per_event_in_siem_index_2023"
        case .addOn2024: "add_on_2024"
        case .standaloneIndexed: "standalone_indexed"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringContentPackStateMeta {
    public enum Sku: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perGbAnalyzed
        case perEventInSiemIndex2023
        case addOn2024
        case standaloneIndexed
        case unknown
        case other(String)
    }
}
