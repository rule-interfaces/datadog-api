public import Datadog_Types
public import Datadog_Types_24
public import Datadog_Types_8
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts23.V1.Synthetics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tests: Tests.Interface, Sendable {
        public protocol Interface {
            var api: DatadogContracts23.V1.Synthetics.Tests.Api { get }
            var browser: DatadogContracts23.V1.Synthetics.Tests.Browser { get }
            var delete: DatadogContracts23.V1.Synthetics.Tests.Delete { get }
            var mobile: DatadogContracts23.V1.Synthetics.Tests.Mobile { get }
            var search: DatadogContracts23.V1.Synthetics.Tests.Search { get }
            var trigger: DatadogContracts23.V1.Synthetics.Tests.Trigger { get }
            var uptimes: DatadogContracts23.V1.Synthetics.Tests.Uptimes { get }
            var results: DatadogContracts23.V1.Synthetics.Tests.Results { get }
            var status: DatadogContracts23.V1.Synthetics.Tests.Status { get }
            func list(_ query: DatadogContracts23.V1.Synthetics.Tests.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.SyntheticsListTestsResponse
            func get(publicId: String) async throws(Datadog.Failure) -> Datadog.SyntheticsTestDetailsWithoutSteps
            func update(publicId: String, _ request: DatadogContracts23.V1.Synthetics.Tests.Request.Update) async throws(Datadog.Failure) -> Datadog.SyntheticsTestDetails
        }
    }
}

extension DatadogContracts23.V1.Synthetics.Tests: HTTP.Interface {}

extension DatadogContracts23.V1.Synthetics.Tests.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/synthetics/tests"
        HTTP.Query.form(DatadogContracts23.V1.Synthetics.Tests.Request.ListQuery.self)
    }
}

extension DatadogContracts23.V1.Synthetics.Tests.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/synthetics/tests/search")
        "api/v1/synthetics/tests"
        \.publicId
    }
}

extension DatadogContracts23.V1.Synthetics.Tests.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/synthetics/tests"
        \.publicId
        HTTP.Body.json(DatadogContracts23.V1.Synthetics.Tests.Request.Update.self)
    }
}

extension DatadogContracts23.V1.Synthetics.Tests {
    public enum Request {}
}

extension DatadogContracts23.V1.Synthetics.Tests.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var pageSize: Int64?
        public var pageNumber: Int64?

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
        }
    }
}

extension DatadogContracts23.V1.Synthetics.Tests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SyntheticsPatchTestOperation]?

        public init(data: [Datadog.SyntheticsPatchTestOperation]? = nil) {
            self.data = data
        }
    }
}
