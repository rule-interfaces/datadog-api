public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DORADeploymentPatchByVersionRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DORADeploymentPatchByVersionRequestAttributes
        public let type: Datadog.DORADeploymentPatchByVersionRequestData.TypeValue

        public init(attributes: Datadog.DORADeploymentPatchByVersionRequestAttributes) {
            self.attributes = attributes
            self.type = .doraDeploymentPatchRequest
        }

        private init(attributes: Datadog.DORADeploymentPatchByVersionRequestAttributes, type: Datadog.DORADeploymentPatchByVersionRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.DORADeploymentPatchByVersionRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DORADeploymentPatchByVersionRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case doraDeploymentPatchRequest = "dora_deployment_patch_request"
    }
}
