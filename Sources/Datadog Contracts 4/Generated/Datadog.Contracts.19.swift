public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_18
public import Datadog_Types_2
public import Datadog_Types_23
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

extension DatadogContracts4.V2.AppBuilder {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apps: Apps.Interface, Sendable {
        public protocol Interface {
            var deployment: DatadogContracts4.V2.AppBuilder.Apps.Deployment { get }
            var favorite: DatadogContracts4.V2.AppBuilder.Apps.Favorite { get }
            var protectionLevel: DatadogContracts4.V2.AppBuilder.Apps.ProtectionLevel { get }
            var selfService: DatadogContracts4.V2.AppBuilder.Apps.SelfService { get }
            var tags: DatadogContracts4.V2.AppBuilder.Apps.Tags { get }
            var versionName: DatadogContracts4.V2.AppBuilder.Apps.VersionName { get }
            var versions: DatadogContracts4.V2.AppBuilder.Apps.Versions { get }
            func list(_ query: DatadogContracts4.V2.AppBuilder.Apps.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListAppsResponse
            func create(_ request: DatadogContracts4.V2.AppBuilder.Apps.Request.Create) async throws(Datadog.Failure) -> Datadog.CreateAppResponse
            func delete(_ request: DatadogContracts4.V2.AppBuilder.Apps.Request.DeleteRequest) async throws(Datadog.Failure) -> Datadog.DeleteAppsResponse
            func get(appId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: DatadogContracts4.V2.AppBuilder.Apps.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.GetAppResponse
            func update(appId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: DatadogContracts4.V2.AppBuilder.Apps.Request.Update) async throws(Datadog.Failure) -> Datadog.UpdateAppResponse
            func delete(appId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.DeleteAppResponse
            func publishRequest(
                appId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts4.V2.AppBuilder.Apps.Request.PublishRequest
            ) async throws(Datadog.Failure) -> Datadog.PublishAppResponse
            func revert(appId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: DatadogContracts4.V2.AppBuilder.Apps.Request.RevertQuery) async throws(Datadog.Failure) -> Datadog.UpdateAppResponse
        }
    }
}

extension DatadogContracts4.V2.AppBuilder.Apps: HTTP.Interface {}

extension DatadogContracts4.V2.AppBuilder.Apps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/app-builder/apps"
        HTTP.Query.form(DatadogContracts4.V2.AppBuilder.Apps.Request.ListQuery.self)
    }
}

extension DatadogContracts4.V2.AppBuilder.Apps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/app-builder/apps"
        HTTP.Body.json(DatadogContracts4.V2.AppBuilder.Apps.Request.Create.self)
    }
}

extension DatadogContracts4.V2.AppBuilder.Apps.DeleteRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/app-builder/apps"
        HTTP.Body.json(DatadogContracts4.V2.AppBuilder.Apps.Request.DeleteRequest.self)
    }
}

extension DatadogContracts4.V2.AppBuilder.Apps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/app-builder/apps"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts4.V2.AppBuilder.Apps.Request.GetQuery.self)
    }
}

extension DatadogContracts4.V2.AppBuilder.Apps.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/app-builder/apps"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts4.V2.AppBuilder.Apps.Request.Update.self)
    }
}

extension DatadogContracts4.V2.AppBuilder.Apps.DeleteAppId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/app-builder/apps"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts4.V2.AppBuilder.Apps.PublishRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/app-builder/apps"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "publish-request"
        HTTP.Body.json(DatadogContracts4.V2.AppBuilder.Apps.Request.PublishRequest.self)
    }
}

extension DatadogContracts4.V2.AppBuilder.Apps.Revert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/app-builder/apps"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "revert"
        HTTP.Query.form(DatadogContracts4.V2.AppBuilder.Apps.Request.RevertQuery.self)
    }
}

extension DatadogContracts4.V2.AppBuilder.Apps {
    public enum Request {}
}

extension DatadogContracts4.V2.AppBuilder.Apps.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var limit: Int64?
        public var page: Int64?
        @Named("filter[user_name]")
        public var filterUserName: String?
        @Named("filter[user_uuid]")
        public var filterUserUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("filter[name]")
        public var filterName: String?
        @Named("filter[query]")
        public var filterQuery: String?
        @Named("filter[deployed]")
        public var filterDeployed: Bool?
        @Named("filter[tags]")
        public var filterTags: String?
        @Named("filter[favorite]")
        public var filterFavorite: Bool?
        @Named("filter[self_service]")
        public var filterSelfService: Bool?
        public var sort: Datadog.Joined<String>?

        public init(
            limit: Int64? = nil,
            page: Int64? = nil,
            filterUserName: String? = nil,
            filterUserUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            filterName: String? = nil,
            filterQuery: String? = nil,
            filterDeployed: Bool? = nil,
            filterTags: String? = nil,
            filterFavorite: Bool? = nil,
            filterSelfService: Bool? = nil,
            sort: Datadog.Joined<String>? = nil
        ) {
            self.limit = limit
            self.page = page
            self.filterUserName = filterUserName
            self.filterUserUuid = filterUserUuid
            self.filterName = filterName
            self.filterQuery = filterQuery
            self.filterDeployed = filterDeployed
            self.filterTags = filterTags
            self.filterFavorite = filterFavorite
            self.filterSelfService = filterSelfService
            self.sort = sort
        }
    }
}

extension DatadogContracts4.V2.AppBuilder.Apps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateAppRequestData?

        public init(data: Datadog.CreateAppRequestData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts4.V2.AppBuilder.Apps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteRequest: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.DeleteAppsRequestDataItems]?

        public init(data: [Datadog.DeleteAppsRequestDataItems]? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts4.V2.AppBuilder.Apps.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var version: String?

        public init(version: String? = nil) {
            self.version = version
        }
    }
}

extension DatadogContracts4.V2.AppBuilder.Apps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdateAppRequestData?

        public init(data: Datadog.UpdateAppRequestData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts4.V2.AppBuilder.Apps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublishRequest: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreatePublishRequestRequestData?

        public init(data: Datadog.CreatePublishRequestRequestData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts4.V2.AppBuilder.Apps.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct RevertQuery: Hashable, Sendable, Form::Form.Coded {
        public var version: String

        public init(version: String) {
            self.version = version
        }
    }
}
