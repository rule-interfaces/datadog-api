public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_22
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts23.V1.Slo {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Correction: Correction.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts23.V1.Slo.Correction.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.SLOCorrectionListResponse
            func create(_ request: DatadogContracts23.V1.Slo.Correction.Request.Create) async throws(Datadog.Failure) -> Datadog.SLOCorrectionResponse
            func get(sloCorrectionId: String) async throws(Datadog.Failure) -> Datadog.SLOCorrectionResponse
            func update(sloCorrectionId: String, _ request: DatadogContracts23.V1.Slo.Correction.Request.Update) async throws(Datadog.Failure) -> Datadog.SLOCorrectionResponse
            func delete(sloCorrectionId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts23.V1.Slo.Correction: HTTP.Interface {}

extension DatadogContracts23.V1.Slo.Correction.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/slo/correction"
        HTTP.Query.form(DatadogContracts23.V1.Slo.Correction.Request.ListQuery.self)
    }
}

extension DatadogContracts23.V1.Slo.Correction.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/slo/correction"
        HTTP.Body.json(DatadogContracts23.V1.Slo.Correction.Request.Create.self)
    }
}

extension DatadogContracts23.V1.Slo.Correction.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/slo/correction"
        \.sloCorrectionId
    }
}

extension DatadogContracts23.V1.Slo.Correction.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/slo/correction"
        \.sloCorrectionId
        HTTP.Body.json(DatadogContracts23.V1.Slo.Correction.Request.Update.self)
    }
}

extension DatadogContracts23.V1.Slo.Correction.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/slo/correction"
        \.sloCorrectionId
    }
}

extension DatadogContracts23.V1.Slo.Correction {
    public enum Request {}
}

extension DatadogContracts23.V1.Slo.Correction.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var offset: Int64?
        public var limit: Int64?

        public init(offset: Int64? = nil, limit: Int64? = nil) {
            self.offset = offset
            self.limit = limit
        }
    }
}

extension DatadogContracts23.V1.Slo.Correction.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SLOCorrectionCreateData?

        public init(data: Datadog.SLOCorrectionCreateData? = nil) {
            self.data = data
        }
    }
}

extension DatadogContracts23.V1.Slo.Correction.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SLOCorrectionUpdateData?

        public init(data: Datadog.SLOCorrectionUpdateData? = nil) {
            self.data = data
        }
    }
}
