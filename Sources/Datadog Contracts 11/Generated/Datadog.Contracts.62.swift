public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_19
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

extension DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            func get(strategyId: String) async throws(Datadog.Failure) -> Datadog.SignalGroupingStrategyConfigurationResponse
            func replace(
                strategyId: String,
                _ request: DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Configuration.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.SignalGroupingStrategyConfigurationResponse
            func delete(strategyId: String, _ query: DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Configuration.Request.DeleteQuery) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Configuration: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Configuration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/signal_grouping/strategies"
        \.strategyId
        "configuration"
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Configuration.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/security_monitoring/signal_grouping/strategies"
        \.strategyId
        "configuration"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Configuration.Request.Replace.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Configuration.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/security_monitoring/signal_grouping/strategies"
        \.strategyId
        "configuration"
        HTTP.Query.form(DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Configuration.Request.DeleteQuery.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Configuration {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Configuration.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SignalGroupingStrategyConfigurationUpdateData

        public init(data: Datadog.SignalGroupingStrategyConfigurationUpdateData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SignalGrouping.Strategies.Configuration.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        public var version: Int64

        public init(version: Int64) {
            self.version = version
        }
    }
}
