public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts12.V2.Integration.Aws.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MetricNameFilterPreview: MetricNameFilterPreview.Interface, Sendable {
        public protocol Interface {
            func get(awsAccountConfigId: String) async throws(Datadog.Failure) -> Datadog.AWSMetricNameFilterPreviewResponse
            func create(
                awsAccountConfigId: String,
                _ request: DatadogContracts12.V2.Integration.Aws.Accounts.MetricNameFilterPreview.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.AWSMetricNameFilterPreviewResponse
        }
    }
}

extension DatadogContracts12.V2.Integration.Aws.Accounts.MetricNameFilterPreview: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.Aws.Accounts.MetricNameFilterPreview.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/aws/accounts"
        \.awsAccountConfigId
        "metric_name_filter_preview"
    }
}

extension DatadogContracts12.V2.Integration.Aws.Accounts.MetricNameFilterPreview.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration/aws/accounts"
        \.awsAccountConfigId
        "metric_name_filter_preview"
        HTTP.Body.json(DatadogContracts12.V2.Integration.Aws.Accounts.MetricNameFilterPreview.Request.Create.self)
    }
}

extension DatadogContracts12.V2.Integration.Aws.Accounts.MetricNameFilterPreview {
    public enum Request {}
}

extension DatadogContracts12.V2.Integration.Aws.Accounts.MetricNameFilterPreview.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AWSMetricNameFilterPreviewRequestData

        public init(data: Datadog.AWSMetricNameFilterPreviewRequestData) {
            self.data = data
        }
    }
}
