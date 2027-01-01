public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_16
public import Datadog_Types_19
public import Datadog_Types_23
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts4.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FeatureFlags: FeatureFlags.Interface, Sendable {
        public protocol Interface {
            var environments: DatadogContracts4.V2.FeatureFlags.Environments { get }
            var exposureSchedules: DatadogContracts4.V2.FeatureFlags.ExposureSchedules { get }
            var history: DatadogContracts4.V2.FeatureFlags.History { get }
            var savedFilters: DatadogContracts4.V2.FeatureFlags.SavedFilters { get }
            var suggestions: DatadogContracts4.V2.FeatureFlags.Suggestions { get }
            var variants: DatadogContracts4.V2.FeatureFlags.Variants { get }
            func list(_ query: DatadogContracts4.V2.FeatureFlags.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListFeatureFlagsResponse
            func create(
                _ query: DatadogContracts4.V2.FeatureFlags.Request.CreateQuery,
                _ request: DatadogContracts4.V2.FeatureFlags.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.FeatureFlagResponse
            func get(featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.FeatureFlagResponse
            func update(
                featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts4.V2.FeatureFlags.Request.UpdateQuery,
                _ request: DatadogContracts4.V2.FeatureFlags.Request.Update
            ) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, DatadogContracts4.V2.FeatureFlags.Reply.UpdateReply>
            func archive(
                featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts4.V2.FeatureFlags.Request.ArchiveQuery
            ) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, DatadogContracts4.V2.FeatureFlags.Reply.ArchiveReply>
            func requireApproval(
                featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts4.V2.FeatureFlags.Request.RequireApproval
            ) async throws(Datadog.Failure) -> Datadog.FeatureFlagResponse
            func suggestionsFeatureFlagId(
                featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts4.V2.FeatureFlags.Request.SuggestionsFeatureFlagId
            ) async throws(Datadog.Failure) -> Datadog.FeatureFlagSuggestionResponse
            func unarchive(
                featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts4.V2.FeatureFlags.Request.UnarchiveQuery
            ) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, DatadogContracts4.V2.FeatureFlags.Reply.UnarchiveReply>
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags: HTTP.Interface {}

extension DatadogContracts4.V2.FeatureFlags.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/feature-flags"
        HTTP.Query.form(DatadogContracts4.V2.FeatureFlags.Request.ListQuery.self)
    }
}

extension DatadogContracts4.V2.FeatureFlags.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/feature-flags"
        HTTP.Query.form(DatadogContracts4.V2.FeatureFlags.Request.CreateQuery.self)
        HTTP.Body.json(DatadogContracts4.V2.FeatureFlags.Request.Create.self)
    }
}

extension DatadogContracts4.V2.FeatureFlags.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/feature-flags/environments", "api/v2/feature-flags/history", "api/v2/feature-flags/saved-filters")
        "api/v2/feature-flags"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts4.V2.FeatureFlags.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/feature-flags"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts4.V2.FeatureFlags.Request.UpdateQuery.self)
        HTTP.Body.json(DatadogContracts4.V2.FeatureFlags.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<DatadogContracts4.V2.FeatureFlags.Reply.UpdateReply>>, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), DatadogContracts4.V2.FeatureFlags.Reply.UpdateReply.coder), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts4.V2.FeatureFlags.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/feature-flags"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "archive"
        HTTP.Query.form(DatadogContracts4.V2.FeatureFlags.Request.ArchiveQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<DatadogContracts4.V2.FeatureFlags.Reply.ArchiveReply>>, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), DatadogContracts4.V2.FeatureFlags.Reply.ArchiveReply.coder), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts4.V2.FeatureFlags.RequireApproval: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/feature-flags"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "require-approval"
        HTTP.Body.json(DatadogContracts4.V2.FeatureFlags.Request.RequireApproval.self)
    }
}

extension DatadogContracts4.V2.FeatureFlags.SuggestionsFeatureFlagId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/feature-flags"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "suggestions"
        HTTP.Body.json(DatadogContracts4.V2.FeatureFlags.Request.SuggestionsFeatureFlagId.self)
    }
}

extension DatadogContracts4.V2.FeatureFlags.Unarchive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/feature-flags"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "unarchive"
        HTTP.Query.form(DatadogContracts4.V2.FeatureFlags.Request.UnarchiveQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<DatadogContracts4.V2.FeatureFlags.Reply.UnarchiveReply>>, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), DatadogContracts4.V2.FeatureFlags.Reply.UnarchiveReply.coder), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts4.V2.FeatureFlags {
    public enum Request {}
}

extension DatadogContracts4.V2.FeatureFlags.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var key: String?
        public var isArchived: Bool?
        public var limit: Int64?
        public var offset: Int64?
        public var tags: [String]?
        public var teams: [String]?
        public var productionStatus: [DatadogContracts4.V2.FeatureFlags.Request.ListQuery.ProductionStatus]?
        public var distributionChannel: DatadogContracts4.V2.FeatureFlags.Request.ListQuery.DistributionChannel?
        public var search: String?
        public var valueType: [DatadogContracts4.V2.FeatureFlags.Request.ListQuery.ValueType]?
        public var createdBy: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var flagIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var stalenessStatus: DatadogContracts4.V2.FeatureFlags.Request.ListQuery.StalenessStatus?
        public var savedFilterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sort: String?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[offset]")
        public var pageOffset: Int64?

        public init(
            key: String? = nil,
            isArchived: Bool? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            tags: [String]? = nil,
            teams: [String]? = nil,
            productionStatus: [DatadogContracts4.V2.FeatureFlags.Request.ListQuery.ProductionStatus]? = nil,
            distributionChannel: DatadogContracts4.V2.FeatureFlags.Request.ListQuery.DistributionChannel? = nil,
            search: String? = nil,
            valueType: [DatadogContracts4.V2.FeatureFlags.Request.ListQuery.ValueType]? = nil,
            createdBy: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            flagIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            stalenessStatus: DatadogContracts4.V2.FeatureFlags.Request.ListQuery.StalenessStatus? = nil,
            savedFilterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sort: String? = nil,
            pageLimit: Int64? = nil,
            pageOffset: Int64? = nil
        ) {
            self.key = key
            self.isArchived = isArchived
            self.limit = limit
            self.offset = offset
            self.tags = tags
            self.teams = teams
            self.productionStatus = productionStatus
            self.distributionChannel = distributionChannel
            self.search = search
            self.valueType = valueType
            self.createdBy = createdBy
            self.flagIds = flagIds
            self.stalenessStatus = stalenessStatus
            self.savedFilterId = savedFilterId
            self.sort = sort
            self.pageLimit = pageLimit
            self.pageOffset = pageOffset
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var creationSource: DatadogContracts4.V2.FeatureFlags.Request.CreateQuery.CreationSource?

        public init(creationSource: DatadogContracts4.V2.FeatureFlags.Request.CreateQuery.CreationSource? = nil) {
            self.creationSource = creationSource
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateFeatureFlagData

        public init(data: Datadog.CreateFeatureFlagData) {
            self.data = data
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var creationSource: DatadogContracts4.V2.FeatureFlags.Request.UpdateQuery.CreationSource?

        public init(creationSource: DatadogContracts4.V2.FeatureFlags.Request.UpdateQuery.CreationSource? = nil) {
            self.creationSource = creationSource
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdateFeatureFlagData

        public init(data: Datadog.UpdateFeatureFlagData) {
            self.data = data
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ArchiveQuery: Hashable, Sendable, Form::Form.Coded {
        public var creationSource: DatadogContracts4.V2.FeatureFlags.Request.ArchiveQuery.CreationSource?

        public init(creationSource: DatadogContracts4.V2.FeatureFlags.Request.ArchiveQuery.CreationSource? = nil) {
            self.creationSource = creationSource
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequireApproval: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdateFeatureFlagApprovalsData

        public init(data: Datadog.UpdateFeatureFlagApprovalsData) {
            self.data = data
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuggestionsFeatureFlagId: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateFlagSuggestionData

        public init(data: Datadog.CreateFlagSuggestionData) {
            self.data = data
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UnarchiveQuery: Hashable, Sendable, Form::Form.Coded {
        public var creationSource: DatadogContracts4.V2.FeatureFlags.Request.UnarchiveQuery.CreationSource?

        public init(creationSource: DatadogContracts4.V2.FeatureFlags.Request.UnarchiveQuery.CreationSource? = nil) {
            self.creationSource = creationSource
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags {
    public enum Reply {}
}

extension DatadogContracts4.V2.FeatureFlags.Reply {
    public enum UpdateReply: Hashable, Sendable {
        case ok(Datadog.FeatureFlagResponse)
        case created(Datadog.FeatureFlagSuggestionResponse)
    }
}

extension DatadogContracts4.V2.FeatureFlags.Reply {
    public enum ArchiveReply: Hashable, Sendable {
        case ok(Datadog.FeatureFlagResponse)
        case created(Datadog.FeatureFlagSuggestionResponse)
    }
}

extension DatadogContracts4.V2.FeatureFlags.Reply {
    public enum UnarchiveReply: Hashable, Sendable {
        case ok(Datadog.FeatureFlagResponse)
        case created(Datadog.FeatureFlagSuggestionResponse)
    }
}

extension DatadogContracts4.V2.FeatureFlags.Request.ListQuery.ProductionStatus {
    public var description: String { rawValue }
}

extension DatadogContracts4.V2.FeatureFlags.Request.ListQuery.DistributionChannel {
    public var description: String { rawValue }
}

extension DatadogContracts4.V2.FeatureFlags.Request.ListQuery.ValueType {
    public var description: String { rawValue }
}

extension DatadogContracts4.V2.FeatureFlags.Request.ListQuery.StalenessStatus {
    public var description: String { rawValue }
}

extension DatadogContracts4.V2.FeatureFlags.Request.ListQuery {
    public enum ProductionStatus: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case enabled = "ENABLED"
        case disabled = "DISABLED"
        case overridden = "OVERRIDDEN"
    }
}

extension DatadogContracts4.V2.FeatureFlags.Request.ListQuery {
    public enum DistributionChannel: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case all = "ALL"
        case client = "CLIENT"
        case server = "SERVER"
    }
}

extension DatadogContracts4.V2.FeatureFlags.Request.ListQuery {
    public enum ValueType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case boolean = "BOOLEAN"
        case integer = "INTEGER"
        case numeric = "NUMERIC"
        case string = "STRING"
        case json = "JSON"
    }
}

extension DatadogContracts4.V2.FeatureFlags.Request.ListQuery {
    public enum StalenessStatus: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case active = "ACTIVE"
        case stale = "STALE"
        case permanent = "PERMANENT"
    }
}

extension DatadogContracts4.V2.FeatureFlags.Request.CreateQuery.CreationSource {
    public var description: String { rawValue }
}

extension DatadogContracts4.V2.FeatureFlags.Request.CreateQuery {
    public enum CreationSource: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case ui = "UI"
        case mcp = "MCP"
        case tf = "TF"
    }
}

extension DatadogContracts4.V2.FeatureFlags.Request.UpdateQuery.CreationSource {
    public var description: String { rawValue }
}

extension DatadogContracts4.V2.FeatureFlags.Request.UpdateQuery {
    public enum CreationSource: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case ui = "UI"
        case mcp = "MCP"
        case tf = "TF"
    }
}

extension DatadogContracts4.V2.FeatureFlags.Reply.UpdateReply {
    static var coder: HTTP.Reply.Cases<DatadogContracts4.V2.FeatureFlags.Reply.UpdateReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(Datadog.FeatureFlagResponse.coder).parse(&reply))
                case 201: .created(try HTTP.Reply.JSON(Datadog.FeatureFlagSuggestionResponse.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: DatadogContracts4.V2.FeatureFlags.Reply.UpdateReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(Datadog.FeatureFlagResponse.coder).serialize(value, into: &reply)
                case (.created(let value), 201): try HTTP.Reply.JSON(Datadog.FeatureFlagSuggestionResponse.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}

extension DatadogContracts4.V2.FeatureFlags.Request.ArchiveQuery.CreationSource {
    public var description: String { rawValue }
}

extension DatadogContracts4.V2.FeatureFlags.Request.ArchiveQuery {
    public enum CreationSource: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case ui = "UI"
        case mcp = "MCP"
        case tf = "TF"
    }
}

extension DatadogContracts4.V2.FeatureFlags.Reply.ArchiveReply {
    static var coder: HTTP.Reply.Cases<DatadogContracts4.V2.FeatureFlags.Reply.ArchiveReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(Datadog.FeatureFlagResponse.coder).parse(&reply))
                case 201: .created(try HTTP.Reply.JSON(Datadog.FeatureFlagSuggestionResponse.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: DatadogContracts4.V2.FeatureFlags.Reply.ArchiveReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(Datadog.FeatureFlagResponse.coder).serialize(value, into: &reply)
                case (.created(let value), 201): try HTTP.Reply.JSON(Datadog.FeatureFlagSuggestionResponse.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}

extension DatadogContracts4.V2.FeatureFlags.Request.UnarchiveQuery.CreationSource {
    public var description: String { rawValue }
}

extension DatadogContracts4.V2.FeatureFlags.Request.UnarchiveQuery {
    public enum CreationSource: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case ui = "UI"
        case mcp = "MCP"
        case tf = "TF"
    }
}

extension DatadogContracts4.V2.FeatureFlags.Reply.UnarchiveReply {
    static var coder: HTTP.Reply.Cases<DatadogContracts4.V2.FeatureFlags.Reply.UnarchiveReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(Datadog.FeatureFlagResponse.coder).parse(&reply))
                case 201: .created(try HTTP.Reply.JSON(Datadog.FeatureFlagSuggestionResponse.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: DatadogContracts4.V2.FeatureFlags.Reply.UnarchiveReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(Datadog.FeatureFlagResponse.coder).serialize(value, into: &reply)
                case (.created(let value), 201): try HTTP.Reply.JSON(Datadog.FeatureFlagSuggestionResponse.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}
