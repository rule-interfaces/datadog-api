public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringContentPackEntityDetails: Hashable, Sendable, JSON.Coded {
        public var cpActivation: Datadog.SecurityMonitoringContentPackEntityDetails.CpActivation
        public let type: Datadog.SecurityMonitoringContentPackEntityDetails.TypeValue

        public init(cpActivation: Datadog.SecurityMonitoringContentPackEntityDetails.CpActivation) {
            self.cpActivation = cpActivation
            self.type = .entity
        }

        private init(cpActivation: Datadog.SecurityMonitoringContentPackEntityDetails.CpActivation, type: Datadog.SecurityMonitoringContentPackEntityDetails.TypeValue) {
            self.cpActivation = cpActivation
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringContentPackEntityDetails.CpActivation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "never_activated": .neverActivated
            case "activated": .activated
            case "deactivated": .deactivated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .neverActivated: "never_activated"
        case .activated: "activated"
        case .deactivated: "deactivated"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringContentPackEntityDetails.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringContentPackEntityDetails {
    public enum CpActivation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case neverActivated
        case activated
        case deactivated
        case other(String)
    }
}

extension Datadog.SecurityMonitoringContentPackEntityDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}
