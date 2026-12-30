import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DORADeploymentObject: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.DORADeploymentObject.TypeValue.doraDeployment)
        public let type: Datadog.DORADeploymentObject.TypeValue
        public var attributes: Datadog.DORADeploymentObjectAttributes?
        public var id: String?

        public init(attributes: Datadog.DORADeploymentObjectAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .doraDeployment
        }

        private init(type: Datadog.DORADeploymentObject.TypeValue, attributes: Datadog.DORADeploymentObjectAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.DORADeploymentObject.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DORADeploymentObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case doraDeployment = "dora_deployment"
    }
}
