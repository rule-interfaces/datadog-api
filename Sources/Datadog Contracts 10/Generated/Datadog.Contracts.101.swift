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

extension DatadogContracts10.V2.Security.Siem {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IocExplorer: IocExplorer.Interface, Sendable {
        public protocol Interface {
            var indicator: DatadogContracts10.V2.Security.Siem.IocExplorer.Indicator { get }
            var triage: DatadogContracts10.V2.Security.Siem.IocExplorer.Triage { get }
            func list(_ query: DatadogContracts10.V2.Security.Siem.IocExplorer.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.IoCExplorerListResponse
        }
    }
}

extension DatadogContracts10.V2.Security.Siem.IocExplorer: HTTP.Interface {}

extension DatadogContracts10.V2.Security.Siem.IocExplorer.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/siem/ioc-explorer"
        HTTP.Query.form(DatadogContracts10.V2.Security.Siem.IocExplorer.Request.ListQuery.self)
    }
}

extension DatadogContracts10.V2.Security.Siem.IocExplorer {
    public enum Request {}
}

extension DatadogContracts10.V2.Security.Siem.IocExplorer.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var limit: Int32?
        public var offset: Int32?
        public var query: String?
        @Named("sort[column]")
        public var sortColumn: String?
        @Named("sort[order]")
        public var sortOrder: String?
        public var ocsf: Bool?
        public var workedBy: String?
        public var triageState: DatadogContracts10.V2.Security.Siem.IocExplorer.Request.ListQuery.TriageState?

        public init(
            limit: Int32? = nil,
            offset: Int32? = nil,
            query: String? = nil,
            sortColumn: String? = nil,
            sortOrder: String? = nil,
            ocsf: Bool? = nil,
            workedBy: String? = nil,
            triageState: DatadogContracts10.V2.Security.Siem.IocExplorer.Request.ListQuery.TriageState? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.query = query
            self.sortColumn = sortColumn
            self.sortOrder = sortOrder
            self.ocsf = ocsf
            self.workedBy = workedBy
            self.triageState = triageState
        }
    }
}

extension DatadogContracts10.V2.Security.Siem.IocExplorer.Request.ListQuery.TriageState {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Security.Siem.IocExplorer.Request.ListQuery {
    public enum TriageState: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case notReviewed = "not_reviewed"
        case reviewed
    }
}
