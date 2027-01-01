public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_20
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

extension DatadogContracts3.V2.Experiments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Protocols: Protocols.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts3.V2.Experiments.Protocols.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ExperimentsPublicProtocolListResponseArray
            func create(_ request: DatadogContracts3.V2.Experiments.Protocols.Request.Create) async throws(Datadog.Failure) -> Datadog.ExperimentsPublicProtocolResponse
            func get(protocolId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.ExperimentsPublicProtocolResponse
            func replace(
                protocolId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts3.V2.Experiments.Protocols.Request.ReplaceQuery,
                _ request: DatadogContracts3.V2.Experiments.Protocols.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsPublicProtocolResponse
            func update(
                protocolId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts3.V2.Experiments.Protocols.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsPublicProtocolResponse
            func delete(protocolId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: DatadogContracts3.V2.Experiments.Protocols.Request.DeleteQuery) async throws(Datadog.Failure)
            func archive(
                protocolId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts3.V2.Experiments.Protocols.Request.ArchiveQuery
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsPublicProtocolResponse
            func publish(protocolId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.ExperimentsPublicProtocolResponse
        }
    }
}

extension DatadogContracts3.V2.Experiments.Protocols: HTTP.Interface {}

extension DatadogContracts3.V2.Experiments.Protocols.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experiments/protocols"
        HTTP.Query.form(DatadogContracts3.V2.Experiments.Protocols.Request.ListQuery.self)
    }
}

extension DatadogContracts3.V2.Experiments.Protocols.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments/protocols"
        HTTP.Body.json(DatadogContracts3.V2.Experiments.Protocols.Request.Create.self)
    }
}

extension DatadogContracts3.V2.Experiments.Protocols.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experiments/protocols"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts3.V2.Experiments.Protocols.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/experiments/protocols"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts3.V2.Experiments.Protocols.Request.ReplaceQuery.self)
        HTTP.Body.json(DatadogContracts3.V2.Experiments.Protocols.Request.Replace.self)
    }
}

extension DatadogContracts3.V2.Experiments.Protocols.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/experiments/protocols"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts3.V2.Experiments.Protocols.Request.Update.self)
    }
}

extension DatadogContracts3.V2.Experiments.Protocols.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/experiments/protocols"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts3.V2.Experiments.Protocols.Request.DeleteQuery.self)
    }
}

extension DatadogContracts3.V2.Experiments.Protocols.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments/protocols"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "archive"
        HTTP.Query.form(DatadogContracts3.V2.Experiments.Protocols.Request.ArchiveQuery.self)
    }
}

extension DatadogContracts3.V2.Experiments.Protocols.Publish: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments/protocols"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "publish"
    }
}

extension DatadogContracts3.V2.Experiments.Protocols {
    public enum Request {}
}

extension DatadogContracts3.V2.Experiments.Protocols.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[status]")
        public var filterStatus: [DatadogContracts3.V2.Experiments.Protocols.Request.ListQuery.FilterStatus]?
        @Named("filter[primary_metric_id]")
        public var filterPrimaryMetricId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("filter[query]")
        public var filterQuery: String?
        @Named("filter[subject_type_id]")
        public var filterSubjectTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[offset]")
        public var pageOffset: Int64?
        public var sort: String?

        public init(
            filterStatus: [DatadogContracts3.V2.Experiments.Protocols.Request.ListQuery.FilterStatus]? = nil,
            filterPrimaryMetricId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            filterQuery: String? = nil,
            filterSubjectTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            pageLimit: Int64? = nil,
            pageOffset: Int64? = nil,
            sort: String? = nil
        ) {
            self.filterStatus = filterStatus
            self.filterPrimaryMetricId = filterPrimaryMetricId
            self.filterQuery = filterQuery
            self.filterSubjectTypeId = filterSubjectTypeId
            self.pageLimit = pageLimit
            self.pageOffset = pageOffset
            self.sort = sort
        }
    }
}

extension DatadogContracts3.V2.Experiments.Protocols.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsCreateExperimentProtocolRequestData

        public init(data: Datadog.ExperimentsCreateExperimentProtocolRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts3.V2.Experiments.Protocols.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form::Form.Coded {
        public var expectedUpdatedAt: String?

        public init(expectedUpdatedAt: String? = nil) {
            self.expectedUpdatedAt = expectedUpdatedAt
        }
    }
}

extension DatadogContracts3.V2.Experiments.Protocols.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsReplaceExperimentProtocolRequestData

        @inline(never)
        public init(data: Datadog.ExperimentsReplaceExperimentProtocolRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts3.V2.Experiments.Protocols.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsPatchExperimentProtocolRequestData

        @inline(never)
        public init(data: Datadog.ExperimentsPatchExperimentProtocolRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts3.V2.Experiments.Protocols.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        public var expectedUpdatedAt: String?

        public init(expectedUpdatedAt: String? = nil) {
            self.expectedUpdatedAt = expectedUpdatedAt
        }
    }
}

extension DatadogContracts3.V2.Experiments.Protocols.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ArchiveQuery: Hashable, Sendable, Form::Form.Coded {
        public var expectedUpdatedAt: String?

        public init(expectedUpdatedAt: String? = nil) {
            self.expectedUpdatedAt = expectedUpdatedAt
        }
    }
}

extension DatadogContracts3.V2.Experiments.Protocols.Request.ListQuery.FilterStatus {
    public var description: String { rawValue }
}

extension DatadogContracts3.V2.Experiments.Protocols.Request.ListQuery {
    public enum FilterStatus: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case draft = "DRAFT"
        case published = "PUBLISHED"
        case archived = "ARCHIVED"
    }
}
