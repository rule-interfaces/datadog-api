public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20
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

extension DatadogContracts3.V2.Experiments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExposureSqlModels: ExposureSqlModels.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts3.V2.Experiments.ExposureSqlModels.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ExperimentsExposureSQLModelV2DTOArray
            func create(_ request: DatadogContracts3.V2.Experiments.ExposureSqlModels.Request.Create) async throws(Datadog.Failure) -> Datadog.ExperimentsExposureSQLModelV2DTO
            func get(
                exposureSqlModelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts3.V2.Experiments.ExposureSqlModels.Request.GetQuery
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsExposureSQLModelV2DTO
            func replace(
                exposureSqlModelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts3.V2.Experiments.ExposureSqlModels.Request.ReplaceQuery,
                _ request: DatadogContracts3.V2.Experiments.ExposureSqlModels.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsUpdateExposureSQLModelV2Response
            func archive(exposureSqlModelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
            func unarchive(exposureSqlModelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts3.V2.Experiments.ExposureSqlModels: HTTP.Interface {}

extension DatadogContracts3.V2.Experiments.ExposureSqlModels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experiments/exposure-sql-models"
        HTTP.Query.form(DatadogContracts3.V2.Experiments.ExposureSqlModels.Request.ListQuery.self)
    }
}

extension DatadogContracts3.V2.Experiments.ExposureSqlModels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments/exposure-sql-models"
        HTTP.Body.json(DatadogContracts3.V2.Experiments.ExposureSqlModels.Request.Create.self)
    }
}

extension DatadogContracts3.V2.Experiments.ExposureSqlModels.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experiments/exposure-sql-models"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts3.V2.Experiments.ExposureSqlModels.Request.GetQuery.self)
    }
}

extension DatadogContracts3.V2.Experiments.ExposureSqlModels.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/experiments/exposure-sql-models"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts3.V2.Experiments.ExposureSqlModels.Request.ReplaceQuery.self)
        HTTP.Body.json(DatadogContracts3.V2.Experiments.ExposureSqlModels.Request.Replace.self)
    }
}

extension DatadogContracts3.V2.Experiments.ExposureSqlModels.Archive: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments/exposure-sql-models"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "archive"
    }
}

extension DatadogContracts3.V2.Experiments.ExposureSqlModels.Unarchive: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments/exposure-sql-models"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "unarchive"
    }
}

extension DatadogContracts3.V2.Experiments.ExposureSqlModels {
    public enum Request {}
}

extension DatadogContracts3.V2.Experiments.ExposureSqlModels.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: [String]?
        public var includeArchived: Bool?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[offset]")
        public var pageOffset: Int64?
        public var search: String?
        public var sort: String?

        public init(include: [String]? = nil, includeArchived: Bool? = nil, pageLimit: Int64? = nil, pageOffset: Int64? = nil, search: String? = nil, sort: String? = nil) {
            self.include = include
            self.includeArchived = includeArchived
            self.pageLimit = pageLimit
            self.pageOffset = pageOffset
            self.search = search
            self.sort = sort
        }
    }
}

extension DatadogContracts3.V2.Experiments.ExposureSqlModels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsCreateExposureSQLModelV2RequestData

        public init(data: Datadog.ExperimentsCreateExposureSQLModelV2RequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts3.V2.Experiments.ExposureSqlModels.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: [String]?

        public init(include: [String]? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts3.V2.Experiments.ExposureSqlModels.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: [String]?

        public init(include: [String]? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts3.V2.Experiments.ExposureSqlModels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsCreateExposureSQLModelV2RequestData

        public init(data: Datadog.ExperimentsCreateExposureSQLModelV2RequestData) {
            self.data = data
        }
    }
}
