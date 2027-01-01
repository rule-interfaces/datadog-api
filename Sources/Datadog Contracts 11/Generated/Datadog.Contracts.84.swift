import Coder_Macros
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

extension DatadogContracts11.V2.SensitiveDataScanner {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts11.V2.SensitiveDataScanner.Groups.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.SensitiveDataScannerTargetGroupListResponse
            func get(groupId: String) async throws(Datadog.Failure) -> Datadog.SensitiveDataScannerTargetGroupResponse
        }
    }
}

extension DatadogContracts11.V2.SensitiveDataScanner.Groups: HTTP.Interface {}

extension DatadogContracts11.V2.SensitiveDataScanner.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/sensitive-data-scanner/groups"
        HTTP.Query.form(DatadogContracts11.V2.SensitiveDataScanner.Groups.Request.ListQuery.self)
    }
}

extension DatadogContracts11.V2.SensitiveDataScanner.Groups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/sensitive-data-scanner/groups"
        \.groupId
    }
}

extension DatadogContracts11.V2.SensitiveDataScanner.Groups {
    public enum Request {}
}

extension DatadogContracts11.V2.SensitiveDataScanner.Groups.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[target]")
        public var filterTarget: DatadogContracts11.V2.SensitiveDataScanner.Groups.Request.ListQuery.FilterTarget

        public init(filterTarget: DatadogContracts11.V2.SensitiveDataScanner.Groups.Request.ListQuery.FilterTarget) {
            self.filterTarget = filterTarget
        }
    }
}

extension DatadogContracts11.V2.SensitiveDataScanner.Groups.Request.ListQuery.FilterTarget {
    public var description: String { rawValue }
}

extension DatadogContracts11.V2.SensitiveDataScanner.Groups.Request.ListQuery {
    public enum FilterTarget: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case llmObservability = "llm_observability"
        case aiGuard = "ai_guard"
        case code
    }
}
