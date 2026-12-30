public import Datadog_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts23.V1.Synthetics.Tests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: DatadogContracts23.V1.Synthetics.Tests.Search.RequestValues.CallAsFunctionQuery) async throws(Datadog.Failure) -> Datadog.SyntheticsListTestsResponse
        }
    }
}

extension DatadogContracts23.V1.Synthetics.Tests.Search: HTTP.Interface {}

extension DatadogContracts23.V1.Synthetics.Tests.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/synthetics/tests/search"
        HTTP.Query.form(DatadogContracts23.V1.Synthetics.Tests.Search.RequestValues.CallAsFunctionQuery.self)
    }
}

extension DatadogContracts23.V1.Synthetics.Tests.Search {
    public enum RequestValues {}
}

extension DatadogContracts23.V1.Synthetics.Tests.Search.RequestValues {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form::Form.Coded {
        public var text: String?
        public var includeFullConfig: Bool?
        public var facetsOnly: Bool?
        public var start: Int64?
        public var count: Int64?
        public var sort: String?

        public init(text: String? = nil, includeFullConfig: Bool? = nil, facetsOnly: Bool? = nil, start: Int64? = nil, count: Int64? = nil, sort: String? = nil) {
            self.text = text
            self.includeFullConfig = includeFullConfig
            self.facetsOnly = facetsOnly
            self.start = start
            self.count = count
            self.sort = sort
        }
    }
}
