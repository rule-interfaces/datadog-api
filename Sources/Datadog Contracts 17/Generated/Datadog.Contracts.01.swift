public import Datadog_Types
public import Datadog_Types_23
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts17.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PrunedTrace: PrunedTrace.Interface, Sendable {
        public protocol Interface {
            func get(traceId: String, _ query: DatadogContracts17.V2.PrunedTrace.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.PrunedTraceResponse
        }
    }
}

extension DatadogContracts17.V2.PrunedTrace: HTTP.Interface {}

extension DatadogContracts17.V2.PrunedTrace.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/pruned_trace"
        \.traceId
        HTTP.Query.form(DatadogContracts17.V2.PrunedTrace.Request.GetQuery.self)
    }
}

extension DatadogContracts17.V2.PrunedTrace {
    public enum Request {}
}

extension DatadogContracts17.V2.PrunedTrace.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var expandSpanId: Int64?
        public var timeHint: Int32?
        public var forceSource: String?
        public var includePath: [String]?
        public var tagInclude: [String]?
        public var tagExclude: [String]?
        public var onlyServiceEntrySpans: Bool?

        public init(
            expandSpanId: Int64? = nil,
            timeHint: Int32? = nil,
            forceSource: String? = nil,
            includePath: [String]? = nil,
            tagInclude: [String]? = nil,
            tagExclude: [String]? = nil,
            onlyServiceEntrySpans: Bool? = nil
        ) {
            self.expandSpanId = expandSpanId
            self.timeHint = timeHint
            self.forceSource = forceSource
            self.includePath = includePath
            self.tagInclude = tagInclude
            self.tagExclude = tagExclude
            self.onlyServiceEntrySpans = onlyServiceEntrySpans
        }
    }
}
