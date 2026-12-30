public import Coder
public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_19
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            var bulk: DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Bulk { get }
            func list(
                _ query: DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.SampleLogGenerationSubscriptionsResponse
            func create(
                _ request: DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.SampleLogGenerationSubscriptionResponse
            func delete(contentPackId: String) async throws(Datadog.Failure) -> Datadog.SampleLogGenerationSubscriptionResponse
        }
    }
}

extension DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions: HTTP.Interface {}

extension DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/sample_log_generation/subscriptions"
        HTTP.Query.form(DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Request.ListQuery.self)
    }
}

extension DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/sample_log_generation/subscriptions"
        HTTP.Body.json(DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Request.Create.self)
    }
}

extension DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/security_monitoring/sample_log_generation/subscriptions"
        \.contentPackId
    }
}

extension DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions {
    public enum Request {}
}

extension DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var status: DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Request.ListQuery.Status?
        public var startTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            status: DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Request.ListQuery.Status? = nil,
            startTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.status = status
            self.startTimestamp = startTimestamp
            self.endTimestamp = endTimestamp
        }
    }
}

extension DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SampleLogGenerationSubscriptionCreateData

        public init(data: Datadog.SampleLogGenerationSubscriptionCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case active
        case all
    }
}
