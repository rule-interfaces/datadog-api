public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts12.V2.Integration.Aws {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ValidateCcmConfig: ValidateCcmConfig.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts12.V2.Integration.Aws.ValidateCcmConfig.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.AWSCcmConfigValidationResponse
        }
    }
}

extension DatadogContracts12.V2.Integration.Aws.ValidateCcmConfig: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.Aws.ValidateCcmConfig.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration/aws/validate_ccm_config"
        HTTP.Body.json(DatadogContracts12.V2.Integration.Aws.ValidateCcmConfig.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts12.V2.Integration.Aws.ValidateCcmConfig {
    public enum RequestValues {}
}

extension DatadogContracts12.V2.Integration.Aws.ValidateCcmConfig.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AWSCcmConfigValidationRequestData

        public init(data: Datadog.AWSCcmConfigValidationRequestData) {
            self.data = data
        }
    }
}
