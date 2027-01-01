public import Datadog_Types
public import Datadog_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V1.Integration.Pagerduty.Configuration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Services: Services.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts14.V1.Integration.Pagerduty.Configuration.Services.Request.Create) async throws(Datadog.Failure) -> Datadog.PagerDutyServiceName
            func get(serviceName: String) async throws(Datadog.Failure) -> Datadog.PagerDutyServiceName
            func replace(serviceName: String, _ request: DatadogContracts14.V1.Integration.Pagerduty.Configuration.Services.Request.Replace) async throws(Datadog.Failure)
            func delete(serviceName: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts14.V1.Integration.Pagerduty.Configuration.Services: HTTP.Interface {}

extension DatadogContracts14.V1.Integration.Pagerduty.Configuration.Services.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/integration/pagerduty/configuration/services"
        HTTP.Body.json(DatadogContracts14.V1.Integration.Pagerduty.Configuration.Services.Request.Create.self)
    }
}

extension DatadogContracts14.V1.Integration.Pagerduty.Configuration.Services.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/integration/pagerduty/configuration/services"
        \.serviceName
    }
}

extension DatadogContracts14.V1.Integration.Pagerduty.Configuration.Services.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/integration/pagerduty/configuration/services"
        \.serviceName
        HTTP.Body.json(DatadogContracts14.V1.Integration.Pagerduty.Configuration.Services.Request.Replace.self)
    }
}

extension DatadogContracts14.V1.Integration.Pagerduty.Configuration.Services.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/integration/pagerduty/configuration/services"
        \.serviceName
    }
}

extension DatadogContracts14.V1.Integration.Pagerduty.Configuration.Services {
    public enum Request {}
}

extension DatadogContracts14.V1.Integration.Pagerduty.Configuration.Services.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var serviceKey: String
        public var serviceName: String

        public init(serviceKey: String, serviceName: String) {
            self.serviceKey = serviceKey
            self.serviceName = serviceName
        }
    }
}

extension DatadogContracts14.V1.Integration.Pagerduty.Configuration.Services.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var serviceKey: String

        public init(serviceKey: String) {
            self.serviceKey = serviceKey
        }
    }
}
