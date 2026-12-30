import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DORAListDeploymentsRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DORAListDeploymentsRequestAttributes
        @Absent(Datadog.DORAListDeploymentsRequestData.TypeValue.doraDeploymentsListRequest)
        public let type: Datadog.DORAListDeploymentsRequestData.TypeValue

        public init(attributes: Datadog.DORAListDeploymentsRequestAttributes) {
            self.attributes = attributes
            self.type = .doraDeploymentsListRequest
        }

        private init(attributes: Datadog.DORAListDeploymentsRequestAttributes, type: Datadog.DORAListDeploymentsRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.DORAListDeploymentsRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DORAListDeploymentsRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case doraDeploymentsListRequest = "dora_deployments_list_request"
    }
}
