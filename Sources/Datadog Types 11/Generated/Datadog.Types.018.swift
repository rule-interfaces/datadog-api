public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceControlDetectionUpdateData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.GovernanceControlDetectionUpdateData.TypeValue
        public var attributes: Datadog.GovernanceControlDetectionUpdateAttributes?

        public init(attributes: Datadog.GovernanceControlDetectionUpdateAttributes? = nil) {
            self.attributes = attributes
            self.type = .governanceControlDetection
        }

        private init(type: Datadog.GovernanceControlDetectionUpdateData.TypeValue, attributes: Datadog.GovernanceControlDetectionUpdateAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.GovernanceControlDetectionUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GovernanceControlDetectionUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governanceControlDetection = "governance_control_detection"
    }
}
