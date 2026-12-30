public import Datadog_Types
public import Datadog_Types_24
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts12.V2.Integration.Aws {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            var ccmConfig: DatadogContracts12.V2.Integration.Aws.Accounts.CcmConfig { get }
            var metricNameFilterPreview: DatadogContracts12.V2.Integration.Aws.Accounts.MetricNameFilterPreview { get }
            func list(_ query: DatadogContracts12.V2.Integration.Aws.Accounts.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.AWSAccountsResponse
            func create(_ request: DatadogContracts12.V2.Integration.Aws.Accounts.Request.Create) async throws(Datadog.Failure) -> Datadog.AWSAccountResponse
            func get(awsAccountConfigId: String) async throws(Datadog.Failure) -> Datadog.AWSAccountResponse
            func update(awsAccountConfigId: String, _ request: DatadogContracts12.V2.Integration.Aws.Accounts.Request.Update) async throws(Datadog.Failure) -> Datadog.AWSAccountResponse
            func delete(awsAccountConfigId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.Integration.Aws.Accounts: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.Aws.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/aws/accounts"
        HTTP.Query.form(DatadogContracts12.V2.Integration.Aws.Accounts.Request.ListQuery.self)
    }
}

extension DatadogContracts12.V2.Integration.Aws.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration/aws/accounts"
        HTTP.Body.json(DatadogContracts12.V2.Integration.Aws.Accounts.Request.Create.self)
    }
}

extension DatadogContracts12.V2.Integration.Aws.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/aws/accounts"
        \.awsAccountConfigId
    }
}

extension DatadogContracts12.V2.Integration.Aws.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integration/aws/accounts"
        \.awsAccountConfigId
        HTTP.Body.json(DatadogContracts12.V2.Integration.Aws.Accounts.Request.Update.self)
    }
}

extension DatadogContracts12.V2.Integration.Aws.Accounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration/aws/accounts"
        \.awsAccountConfigId
    }
}

extension DatadogContracts12.V2.Integration.Aws.Accounts {
    public enum Request {}
}

extension DatadogContracts12.V2.Integration.Aws.Accounts.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var awsAccountId: String?

        public init(awsAccountId: String? = nil) {
            self.awsAccountId = awsAccountId
        }
    }
}

extension DatadogContracts12.V2.Integration.Aws.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AWSAccountCreateRequestData

        public init(data: Datadog.AWSAccountCreateRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts12.V2.Integration.Aws.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AWSAccountUpdateRequestData

        public init(data: Datadog.AWSAccountUpdateRequestData) {
            self.data = data
        }
    }
}
