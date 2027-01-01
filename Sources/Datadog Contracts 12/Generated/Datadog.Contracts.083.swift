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

extension DatadogContracts12.V2.Synthetics.Tests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PollResults: PollResults.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts12.V2.Synthetics.Tests.PollResults.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.SyntheticsPollTestResultsResponse
        }
    }
}

extension DatadogContracts12.V2.Synthetics.Tests.PollResults: HTTP.Interface {}

extension DatadogContracts12.V2.Synthetics.Tests.PollResults.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/synthetics/tests/poll_results"
        HTTP.Query.form(DatadogContracts12.V2.Synthetics.Tests.PollResults.Request.ListQuery.self)
    }
}

extension DatadogContracts12.V2.Synthetics.Tests.PollResults {
    public enum Request {}
}

extension DatadogContracts12.V2.Synthetics.Tests.PollResults.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var resultIds: String

        public init(resultIds: String) {
            self.resultIds = resultIds
        }
    }
}
