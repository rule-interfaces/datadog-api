public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentV2Detail: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FleetDeploymentV2DetailAttributes
        public var id: String
        public let type: Datadog.FleetDeploymentV2Detail.TypeValue

        public init(attributes: Datadog.FleetDeploymentV2DetailAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .deployment
        }

        private init(attributes: Datadog.FleetDeploymentV2DetailAttributes, id: String, type: Datadog.FleetDeploymentV2Detail.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.FleetDeploymentV2Detail.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FleetDeploymentV2Detail {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deployment
    }
}
