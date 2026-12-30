public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceMitigationRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.GovernanceMitigationRequestData.TypeValue
        public var attributes: Datadog.GovernanceMitigationRequestAttributes?

        public init(attributes: Datadog.GovernanceMitigationRequestAttributes? = nil) {
            self.attributes = attributes
            self.type = .governanceControlDetection
        }

        private init(type: Datadog.GovernanceMitigationRequestData.TypeValue, attributes: Datadog.GovernanceMitigationRequestAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.GovernanceMitigationRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GovernanceMitigationRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governanceControlDetection = "governance_control_detection"
    }
}
