public import Datadog_Types
public import Datadog_Types_22
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts23.V1.Synthetics.Tests.Browser {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Results: Results.Interface, Sendable {
        public protocol Interface {
            func get(
                publicId: String,
                _ query: DatadogContracts23.V1.Synthetics.Tests.Browser.Results.Request.GetPublicIdQuery
            ) async throws(Datadog.Failure) -> Datadog.SyntheticsGetBrowserTestLatestResultsResponse
            func get(publicId: String, resultId: String) async throws(Datadog.Failure) -> Datadog.SyntheticsBrowserTestResultFull
        }
    }
}

extension DatadogContracts23.V1.Synthetics.Tests.Browser.Results: HTTP.Interface {}

extension DatadogContracts23.V1.Synthetics.Tests.Browser.Results.GetPublicIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/synthetics/tests/browser"
        \.publicId
        "results"
        HTTP.Query.form(DatadogContracts23.V1.Synthetics.Tests.Browser.Results.Request.GetPublicIdQuery.self)
    }
}

extension DatadogContracts23.V1.Synthetics.Tests.Browser.Results.GetPublicIdResultId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/synthetics/tests/browser"
        \.publicId
        "results"
        \.resultId
    }
}

extension DatadogContracts23.V1.Synthetics.Tests.Browser.Results {
    public enum Request {}
}

extension DatadogContracts23.V1.Synthetics.Tests.Browser.Results.Request {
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
