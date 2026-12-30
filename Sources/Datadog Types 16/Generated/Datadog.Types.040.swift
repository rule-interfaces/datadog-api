public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DORADeploymentRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DORADeploymentRequestAttributes

        public init(attributes: Datadog.DORADeploymentRequestAttributes) {
            self.attributes = attributes
        }
    }
}
