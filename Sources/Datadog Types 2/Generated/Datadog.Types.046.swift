import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DORADeploymentResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Absent(Datadog.DORADeploymentResponseData.TypeValue.doraDeployment)
        public let type: Datadog.DORADeploymentResponseData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .doraDeployment
        }

        private init(id: String, type: Datadog.DORADeploymentResponseData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DORADeploymentResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DORADeploymentResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case doraDeployment = "dora_deployment"
    }
}
