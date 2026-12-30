public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringContentPackAppSecDetails: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.SecurityMonitoringContentPackAppSecDetails.TypeValue

        public init() {
            self.type = .appsec
        }

        private init(type: Datadog.SecurityMonitoringContentPackAppSecDetails.TypeValue) {
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringContentPackAppSecDetails.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringContentPackAppSecDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appsec
    }
}
