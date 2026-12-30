import Coder_Macros
public import Datadog_Types
public import Datadog_Types_23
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

extension DatadogContracts20.V2.Synthetics.Tests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Results: Results.Interface, Sendable {
        public protocol Interface {
            func list(publicId: String, _ query: DatadogContracts20.V2.Synthetics.Tests.Results.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.SyntheticsTestLatestResultsResponse
            func get(publicId: String, resultId: String, _ query: DatadogContracts20.V2.Synthetics.Tests.Results.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.SyntheticsTestResultResponse
        }
    }
}

extension DatadogContracts20.V2.Synthetics.Tests.Results: HTTP.Interface {}

extension DatadogContracts20.V2.Synthetics.Tests.Results.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/synthetics/tests/fast/{}", "api/v2/synthetics/tests/network/{}")
        "api/v2/synthetics/tests"
        \.publicId
        "results"
        HTTP.Query.form(DatadogContracts20.V2.Synthetics.Tests.Results.Request.ListQuery.self)
    }
}

extension DatadogContracts20.V2.Synthetics.Tests.Results.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/synthetics/tests/browser/{}/results")
        "api/v2/synthetics/tests"
        \.publicId
        "results"
        \.resultId
        HTTP.Query.form(DatadogContracts20.V2.Synthetics.Tests.Results.Request.GetQuery.self)
    }
}

extension DatadogContracts20.V2.Synthetics.Tests.Results {
    public enum Request {}
}

extension DatadogContracts20.V2.Synthetics.Tests.Results.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var fromTs: Int64?
        public var toTs: Int64?
        public var status: DatadogContracts20.V2.Synthetics.Tests.Results.Request.ListQuery.Status?
        @Named("runType")
        public var runType: DatadogContracts20.V2.Synthetics.Tests.Results.Request.ListQuery.RunType?
        public var probeDc: [String]?
        public var deviceId: [String]?

        public init(
            fromTs: Int64? = nil,
            toTs: Int64? = nil,
            status: DatadogContracts20.V2.Synthetics.Tests.Results.Request.ListQuery.Status? = nil,
            runType: DatadogContracts20.V2.Synthetics.Tests.Results.Request.ListQuery.RunType? = nil,
            probeDc: [String]? = nil,
            deviceId: [String]? = nil
        ) {
            self.fromTs = fromTs
            self.toTs = toTs
            self.status = status
            self.runType = runType
            self.probeDc = probeDc
            self.deviceId = deviceId
        }
    }
}

extension DatadogContracts20.V2.Synthetics.Tests.Results.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var eventId: String?
        public var timestamp: Int64?

        public init(eventId: String? = nil, timestamp: Int64? = nil) {
            self.eventId = eventId
            self.timestamp = timestamp
        }
    }
}

extension DatadogContracts20.V2.Synthetics.Tests.Results.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension DatadogContracts20.V2.Synthetics.Tests.Results.Request.ListQuery.RunType {
    public var description: String { rawValue }
}

extension DatadogContracts20.V2.Synthetics.Tests.Results.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case passed
        case failed
        case noData = "no_data"
    }
}

extension DatadogContracts20.V2.Synthetics.Tests.Results.Request.ListQuery {
    public enum RunType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case scheduled
        case fast
        case ci
        case triggered
    }
}
