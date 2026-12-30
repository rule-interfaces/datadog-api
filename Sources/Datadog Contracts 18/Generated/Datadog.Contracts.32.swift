public import Coder
public import Datadog_Types
public import Datadog_Types_13
public import Datadog_Types_18
public import Datadog_Types_21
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

extension DatadogContracts18.V2.Rum.Recover {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Requests: Requests.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts18.V2.Rum.Recover.Requests.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.RUMRecoveryBatchListResponse
            func create(_ request: DatadogContracts18.V2.Rum.Recover.Requests.Request.Create) async throws(Datadog.Failure) -> Datadog.RUMRecoveryCreateResponse
            func get(requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.RUMRecoveryRequestResponse
            func update(
                requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts18.V2.Rum.Recover.Requests.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.RUMRecoveryCancelResponse
        }
    }
}

extension DatadogContracts18.V2.Rum.Recover.Requests: HTTP.Interface {}

extension DatadogContracts18.V2.Rum.Recover.Requests.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/recover/requests"
        HTTP.Query.form(DatadogContracts18.V2.Rum.Recover.Requests.Request.ListQuery.self)
    }
}

extension DatadogContracts18.V2.Rum.Recover.Requests.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/rum/recover/requests"
        HTTP.Body.json(DatadogContracts18.V2.Rum.Recover.Requests.Request.Create.self)
    }
}

extension DatadogContracts18.V2.Rum.Recover.Requests.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/recover/requests"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts18.V2.Rum.Recover.Requests.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/rum/recover/requests"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts18.V2.Rum.Recover.Requests.Request.Update.self)
    }
}

extension DatadogContracts18.V2.Rum.Recover.Requests {
    public enum Request {}
}

extension DatadogContracts18.V2.Rum.Recover.Requests.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public let type: DatadogContracts18.V2.Rum.Recover.Requests.Request.ListQuery.TypeValue
        public var limit: Int32?
        public var cursor: String?
        public var from: Int64?
        public var to: Int64?
        public var query: String?

        public init(limit: Int32? = nil, cursor: String? = nil, from: Int64? = nil, to: Int64? = nil, query: String? = nil) {
            self.limit = limit
            self.cursor = cursor
            self.from = from
            self.to = to
            self.query = query
            self.type = .batch
        }

        private init(type: DatadogContracts18.V2.Rum.Recover.Requests.Request.ListQuery.TypeValue, limit: Int32?, cursor: String?, from: Int64?, to: Int64?, query: String?) {
            self.type = type
            self.limit = limit
            self.cursor = cursor
            self.from = from
            self.to = to
            self.query = query
        }
    }
}

extension DatadogContracts18.V2.Rum.Recover.Requests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMRecoveryCreateData

        public init(data: Datadog.RUMRecoveryCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts18.V2.Rum.Recover.Requests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMRecoveryCancelData

        public init(data: Datadog.RUMRecoveryCancelData) {
            self.data = data
        }
    }
}

extension DatadogContracts18.V2.Rum.Recover.Requests.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension DatadogContracts18.V2.Rum.Recover.Requests.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case batch
    }
}
