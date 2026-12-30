public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_13
public import Datadog_Types_18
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
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts18.V2.Rum.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Archive: Archive.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts18.V2.Rum.Config.Archive.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.RUMArchiveConfigListResponse
            func get(appId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.RUMArchiveConfigResponse
            func replace(
                appId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts18.V2.Rum.Config.Archive.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.RUMArchiveConfigResponse
            func delete(appId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts18.V2.Rum.Config.Archive: HTTP.Interface {}

extension DatadogContracts18.V2.Rum.Config.Archive.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/config/archive"
        HTTP.Query.form(DatadogContracts18.V2.Rum.Config.Archive.Request.ListQuery.self)
    }
}

extension DatadogContracts18.V2.Rum.Config.Archive.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/config/archive"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts18.V2.Rum.Config.Archive.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/rum/config/archive"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts18.V2.Rum.Config.Archive.Request.Replace.self)
    }
}

extension DatadogContracts18.V2.Rum.Config.Archive.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/rum/config/archive"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts18.V2.Rum.Config.Archive {
    public enum Request {}
}

extension DatadogContracts18.V2.Rum.Config.Archive.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[number]")
        public var pageNumber: Int32?
        @Named("page[size]")
        public var pageSize: Int32?

        public init(pageNumber: Int32? = nil, pageSize: Int32? = nil) {
            self.pageNumber = pageNumber
            self.pageSize = pageSize
        }
    }
}

extension DatadogContracts18.V2.Rum.Config.Archive.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMArchiveConfigUpsertData

        public init(data: Datadog.RUMArchiveConfigUpsertData) {
            self.data = data
        }
    }
}
