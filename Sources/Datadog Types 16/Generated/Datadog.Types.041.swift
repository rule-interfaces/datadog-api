public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DORADeploymentPatchRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DORADeploymentPatchRequestAttributes
        public var id: String
        public let type: Datadog.DORADeploymentPatchRequestData.TypeValue

        public init(attributes: Datadog.DORADeploymentPatchRequestAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .doraDeploymentPatchRequest
        }

        private init(attributes: Datadog.DORADeploymentPatchRequestAttributes, id: String, type: Datadog.DORADeploymentPatchRequestData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DORADeploymentPatchRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DORADeploymentPatchRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case doraDeploymentPatchRequest = "dora_deployment_patch_request"
    }
}
