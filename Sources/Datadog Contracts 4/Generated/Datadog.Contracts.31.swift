import Coder_Macros
public import Datadog_Types
public import Datadog_Types_17
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts4.V2.Governance.Control {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Detections: Detections.Interface, Sendable {
        public protocol Interface {
            func list(detectionType: String, _ query: DatadogContracts4.V2.Governance.Control.Detections.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.GovernanceControlDetectionsResponse
        }
    }
}

extension DatadogContracts4.V2.Governance.Control.Detections: HTTP.Interface {}

extension DatadogContracts4.V2.Governance.Control.Detections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/governance/control"
        \.detectionType
        "detections"
        HTTP.Query.form(DatadogContracts4.V2.Governance.Control.Detections.Request.ListQuery.self)
    }
}

extension DatadogContracts4.V2.Governance.Control.Detections {
    public enum Request {}
}

extension DatadogContracts4.V2.Governance.Control.Detections.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[state]")
        public var filterState: String?
        @Named("filter[query]")
        public var filterQuery: String?
        public var sort: String?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("page[size]")
        public var pageSize: Int64?

        public init(filterState: String? = nil, filterQuery: String? = nil, sort: String? = nil, pageNumber: Int64? = nil, pageSize: Int64? = nil) {
            self.filterState = filterState
            self.filterQuery = filterQuery
            self.sort = sort
            self.pageNumber = pageNumber
            self.pageSize = pageSize
        }
    }
}
