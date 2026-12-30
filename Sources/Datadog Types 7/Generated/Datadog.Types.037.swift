public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeverityOverrideResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.SeverityOverrideResponseData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .severityOverride
        }

        private init(id: String, type: Datadog.SeverityOverrideResponseData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SeverityOverrideResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SeverityOverrideResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case severityOverride = "severity_override"
    }
}
