public import Datadog_Types
public import Datadog_Types_22
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts14.V1.Synthetics.Tests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Results: Results.Interface, Sendable {
        public protocol Interface {
            func get(
                publicId: String,
                _ query: DatadogContracts14.V1.Synthetics.Tests.Results.Request.GetPublicIdQuery
            ) async throws(Datadog.Failure) -> Datadog.SyntheticsGetAPITestLatestResultsResponse
            func get(publicId: String, resultId: String) async throws(Datadog.Failure) -> Datadog.SyntheticsAPITestResultFull
        }
    }
}

extension DatadogContracts14.V1.Synthetics.Tests.Results: HTTP.Interface {}

extension DatadogContracts14.V1.Synthetics.Tests.Results.GetPublicIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/synthetics/tests/api/{}", "api/v1/synthetics/tests/browser/{}", "api/v1/synthetics/tests/mobile/{}")
        "api/v1/synthetics/tests"
        \.publicId
        "results"
        HTTP.Query.form(DatadogContracts14.V1.Synthetics.Tests.Results.Request.GetPublicIdQuery.self)
    }
}

extension DatadogContracts14.V1.Synthetics.Tests.Results.GetPublicIdResultId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/synthetics/tests/browser/{}/results")
        "api/v1/synthetics/tests"
        \.publicId
        "results"
        \.resultId
    }
}

extension DatadogContracts14.V1.Synthetics.Tests.Results {
    public enum Request {}
}

extension DatadogContracts14.V1.Synthetics.Tests.Results.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetPublicIdQuery: Hashable, Sendable, Form::Form.Coded {
        public var fromTs: Int64?
        public var toTs: Int64?
        public var probeDc: [String]?

        public init(fromTs: Int64? = nil, toTs: Int64? = nil, probeDc: [String]? = nil) {
            self.fromTs = fromTs
            self.toTs = toTs
            self.probeDc = probeDc
        }
    }
}
