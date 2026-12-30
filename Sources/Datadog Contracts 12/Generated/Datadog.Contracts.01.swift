public import Datadog_Types
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts12.V2.Integration.Aws.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CcmConfig: CcmConfig.Interface, Sendable {
        public protocol Interface {
            func get(awsAccountConfigId: String) async throws(Datadog.Failure) -> Datadog.AWSCcmConfigResponse
            func create(awsAccountConfigId: String, _ request: DatadogContracts12.V2.Integration.Aws.Accounts.CcmConfig.Request.Create) async throws(Datadog.Failure) -> Datadog.AWSCcmConfigResponse
            func update(awsAccountConfigId: String, _ request: DatadogContracts12.V2.Integration.Aws.Accounts.CcmConfig.Request.Update) async throws(Datadog.Failure) -> Datadog.AWSCcmConfigResponse
            func delete(awsAccountConfigId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.Integration.Aws.Accounts.CcmConfig: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.Aws.Accounts.CcmConfig.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/aws/accounts"
        \.awsAccountConfigId
        "ccm_config"
    }
}

extension DatadogContracts12.V2.Integration.Aws.Accounts.CcmConfig.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration/aws/accounts"
        \.awsAccountConfigId
        "ccm_config"
        HTTP.Body.json(DatadogContracts12.V2.Integration.Aws.Accounts.CcmConfig.Request.Create.self)
    }
}

extension DatadogContracts12.V2.Integration.Aws.Accounts.CcmConfig.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integration/aws/accounts"
        \.awsAccountConfigId
        "ccm_config"
        HTTP.Body.json(DatadogContracts12.V2.Integration.Aws.Accounts.CcmConfig.Request.Update.self)
    }
}

extension DatadogContracts12.V2.Integration.Aws.Accounts.CcmConfig.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration/aws/accounts"
        \.awsAccountConfigId
        "ccm_config"
    }
}

extension DatadogContracts12.V2.Integration.Aws.Accounts.CcmConfig {
    public enum Request {}
}

extension DatadogContracts12.V2.Integration.Aws.Accounts.CcmConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AWSCcmConfigRequestData

        public init(data: Datadog.AWSCcmConfigRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts12.V2.Integration.Aws.Accounts.CcmConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AWSCcmConfigRequestData

        public init(data: Datadog.AWSCcmConfigRequestData) {
            self.data = data
        }
    }
}
