public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceControlDetectionData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GovernanceControlDetectionAttributes
        public var id: String
        public let type: Datadog.GovernanceControlDetectionData.TypeValue

        public init(attributes: Datadog.GovernanceControlDetectionAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .governanceControlDetection
        }

        private init(attributes: Datadog.GovernanceControlDetectionAttributes, id: String, type: Datadog.GovernanceControlDetectionData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.GovernanceControlDetectionData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GovernanceControlDetectionData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governanceControlDetection = "governance_control_detection"
    }
}
