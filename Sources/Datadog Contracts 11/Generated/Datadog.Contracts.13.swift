import Coder_Macros
public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_19
public import Datadog_Types_23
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

extension DatadogContracts11.V2.SecurityMonitoring.Configuration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IntegrationConfig: IntegrationConfig.Interface, Sendable {
        public protocol Interface {
            var awsIdentityCenter: DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.AwsIdentityCenter { get }
            var entraId: DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.EntraId { get }
            var validate: DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Validate { get }
            func list(
                _ query: DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringIntegrationConfigsResponse
            func create(
                _ request: DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringIntegrationConfigResponse
            func get(integrationConfigId: String) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringIntegrationConfigResponse
            func update(
                integrationConfigId: String,
                _ request: DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringIntegrationConfigResponse
            func delete(integrationConfigId: String) async throws(Datadog.Failure)
            func validateIntegrationConfigId(integrationConfigId: String) async throws(Datadog.Failure)
            func activate(
                integrationType: String,
                _ request: DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Request.Activate
            ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringIntegrationConfigResponse
            func deactivate(integrationType: String) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringIntegrationConfigResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/configuration/integration_config"
        HTTP.Query.form(DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Request.ListQuery.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/configuration/integration_config"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Request.Create.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/configuration/integration_config"
        \.integrationConfigId
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/security_monitoring/configuration/integration_config"
        \.integrationConfigId
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Request.Update.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/security_monitoring/configuration/integration_config"
        \.integrationConfigId
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.ValidateIntegrationConfigId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/configuration/integration_config"
        \.integrationConfigId
        "validate"
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Activate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/configuration/integration_config"
        \.integrationType
        "activate"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Request.Activate.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Deactivate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/configuration/integration_config"
        \.integrationType
        "deactivate"
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[integration_type]")
        public var filterIntegrationType: DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Request.ListQuery.FilterIntegrationType?

        public init(filterIntegrationType: DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Request.ListQuery.FilterIntegrationType? = nil) {
            self.filterIntegrationType = filterIntegrationType
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringIntegrationConfigCreateData

        public init(data: Datadog.SecurityMonitoringIntegrationConfigCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringIntegrationConfigUpdateData

        public init(data: Datadog.SecurityMonitoringIntegrationConfigUpdateData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Activate: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringIntegrationActivateData?

        public init(data: Datadog.SecurityMonitoringIntegrationActivateData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Request.ListQuery.FilterIntegrationType {
    public var description: String { rawValue }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Request.ListQuery {
    public enum FilterIntegrationType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case googleWorkspace = "GOOGLE_WORKSPACE"
        case okta = "OKTA"
        case entraId = "ENTRA_ID"
        case awsIdentityCenter = "AWS_IDENTITY_CENTER"
        case crowdstrike = "CROWDSTRIKE"
        case sentinelone = "SENTINELONE"
    }
}
