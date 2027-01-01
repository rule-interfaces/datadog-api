public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_17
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
    public struct SubjectTypes: SubjectTypes.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts3.V2.Experiments.SubjectTypes.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ExperimentsSubjectTypeV2DTOArray
            func create(_ request: DatadogContracts3.V2.Experiments.SubjectTypes.Request.Create) async throws(Datadog.Failure) -> Datadog.ExperimentsSubjectTypeV2DTO
            func get(
                subjectTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts3.V2.Experiments.SubjectTypes.Request.GetQuery
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsSubjectTypeV2DTO
            func update(
                subjectTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts3.V2.Experiments.SubjectTypes.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsSubjectTypeV2DTO
            func delete(subjectTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
            func `default`(subjectTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts3.V2.Experiments.SubjectTypes: HTTP.Interface {}

extension DatadogContracts3.V2.Experiments.SubjectTypes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experiments/subject-types"
        HTTP.Query.form(DatadogContracts3.V2.Experiments.SubjectTypes.Request.ListQuery.self)
    }
}

extension DatadogContracts3.V2.Experiments.SubjectTypes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments/subject-types"
        HTTP.Body.json(DatadogContracts3.V2.Experiments.SubjectTypes.Request.Create.self)
    }
}

extension DatadogContracts3.V2.Experiments.SubjectTypes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/experiments/subject-types"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts3.V2.Experiments.SubjectTypes.Request.GetQuery.self)
    }
}

extension DatadogContracts3.V2.Experiments.SubjectTypes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/experiments/subject-types"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts3.V2.Experiments.SubjectTypes.Request.Update.self)
    }
}

extension DatadogContracts3.V2.Experiments.SubjectTypes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/experiments/subject-types"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts3.V2.Experiments.SubjectTypes.Default: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments/subject-types"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "default"
    }
}

extension DatadogContracts3.V2.Experiments.SubjectTypes {
    public enum Request {}
}

extension DatadogContracts3.V2.Experiments.SubjectTypes.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("page[offset]")
        public var pageOffset: Int64?
        public var search: String?
        public var sort: String?

        public init(include: String? = nil, pageLimit: Int64? = nil, pageOffset: Int64? = nil, search: String? = nil, sort: String? = nil) {
            self.include = include
            self.pageLimit = pageLimit
            self.pageOffset = pageOffset
            self.search = search
            self.sort = sort
        }
    }
}

extension DatadogContracts3.V2.Experiments.SubjectTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsCreateSubjectTypeV2RequestData

        public init(data: Datadog.ExperimentsCreateSubjectTypeV2RequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts3.V2.Experiments.SubjectTypes.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts3.V2.Experiments.SubjectTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsPatchSubjectTypeV2RequestData

        public init(data: Datadog.ExperimentsPatchSubjectTypeV2RequestData) {
            self.data = data
        }
    }
}
