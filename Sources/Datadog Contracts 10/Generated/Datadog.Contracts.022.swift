public import Coder
import Coder_Macros
public import Datadog_Types
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562

extension DatadogContracts10.V2.Rum.Operations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: DatadogContracts10.V2.Rum.Operations.Search.RequestValues.CallAsFunctionQuery) async throws(Datadog.Failure) -> Datadog.RUMOperationsListResponse
        }
    }
}

extension DatadogContracts10.V2.Rum.Operations.Search: HTTP.Interface {}

extension DatadogContracts10.V2.Rum.Operations.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/operations/search"
        HTTP.Query.form(DatadogContracts10.V2.Rum.Operations.Search.RequestValues.CallAsFunctionQuery.self)
    }
}

extension DatadogContracts10.V2.Rum.Operations.Search {
    public enum RequestValues {}
}

extension DatadogContracts10.V2.Rum.Operations.Search.RequestValues {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form::Form.Coded {
        public var query: String?
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("page[limit]")
        public var pageLimit: Int64?
        public var creator: String?
        public var team: String?
        public var featureId: String?
        public var applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            query: String? = nil,
            pageOffset: Int64? = nil,
            pageLimit: Int64? = nil,
            creator: String? = nil,
            team: String? = nil,
            featureId: String? = nil,
            applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.query = query
            self.pageOffset = pageOffset
            self.pageLimit = pageLimit
            self.creator = creator
            self.team = team
            self.featureId = featureId
            self.applicationId = applicationId
        }
    }
}
