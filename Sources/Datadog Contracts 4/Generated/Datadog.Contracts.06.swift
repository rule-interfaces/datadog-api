public import Coder
public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_21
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

extension DatadogContracts4.V2.FeatureFlags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SavedFilters: SavedFilters.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts4.V2.FeatureFlags.SavedFilters.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.SavedFiltersListResponse
            func create(_ request: DatadogContracts4.V2.FeatureFlags.SavedFilters.Request.Create) async throws(Datadog.Failure) -> Datadog.SavedFilterResponse
            func get(savedFilterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.SavedFilterResponse
            func update(
                savedFilterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts4.V2.FeatureFlags.SavedFilters.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.SavedFilterResponse
            func archive(savedFilterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags.SavedFilters: HTTP.Interface {}

extension DatadogContracts4.V2.FeatureFlags.SavedFilters.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/feature-flags/saved-filters"
        HTTP.Query.form(DatadogContracts4.V2.FeatureFlags.SavedFilters.Request.ListQuery.self)
    }
}

extension DatadogContracts4.V2.FeatureFlags.SavedFilters.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/feature-flags/saved-filters"
        HTTP.Body.json(DatadogContracts4.V2.FeatureFlags.SavedFilters.Request.Create.self)
    }
}

extension DatadogContracts4.V2.FeatureFlags.SavedFilters.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/feature-flags/saved-filters"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts4.V2.FeatureFlags.SavedFilters.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/feature-flags/saved-filters"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts4.V2.FeatureFlags.SavedFilters.Request.Update.self)
    }
}

extension DatadogContracts4.V2.FeatureFlags.SavedFilters.Archive: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/feature-flags/saved-filters"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "archive"
    }
}

extension DatadogContracts4.V2.FeatureFlags.SavedFilters {
    public enum Request {}
}

extension DatadogContracts4.V2.FeatureFlags.SavedFilters.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var search: String?
        public var offset: Int64?
        public var includeArchived: Bool?
        public var includeRules: Bool?

        public init(search: String? = nil, offset: Int64? = nil, includeArchived: Bool? = nil, includeRules: Bool? = nil) {
            self.search = search
            self.offset = offset
            self.includeArchived = includeArchived
            self.includeRules = includeRules
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags.SavedFilters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateSavedFilterData

        public init(data: Datadog.CreateSavedFilterData) {
            self.data = data
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags.SavedFilters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PatchSavedFilterData

        public init(data: Datadog.PatchSavedFilterData) {
            self.data = data
        }
    }
}
