public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipSettingsRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var autoTag: Bool
        public var confidenceLevel: Datadog.OwnershipSettingsRequestAttributes.ConfidenceLevel

        public init(autoTag: Bool, confidenceLevel: Datadog.OwnershipSettingsRequestAttributes.ConfidenceLevel) {
            self.autoTag = autoTag
            self.confidenceLevel = confidenceLevel
        }
    }
}

extension Datadog.OwnershipSettingsRequestAttributes.ConfidenceLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "high": .high
            case "medium": .medium
            case "low": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .high: "high"
        case .medium: "medium"
        case .low: "low"
        case .other(let value): value
        }
    }
}

extension Datadog.OwnershipSettingsRequestAttributes {
    public enum ConfidenceLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case medium
        case low
        case other(String)
    }
}
