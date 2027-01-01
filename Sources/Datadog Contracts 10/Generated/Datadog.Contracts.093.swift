import Coder_Macros
public import Datadog_Types
public import Datadog_Types_13
public import Datadog_Types_18
public import Datadog_Types_21
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ownership: Ownership.Interface, Sendable {
        public protocol Interface {
            var history: DatadogContracts10.V2.Security.Ownership.History { get }
            var evidence: DatadogContracts10.V2.Security.Ownership.Evidence { get }
            func get(resourceId: String) async throws(Datadog.Failure) -> Datadog.OwnershipInferenceListResponse
            func get(
                resourceId: String,
                ownerType: String,
                _ headers: DatadogContracts10.V2.Security.Ownership.Request.GetResourceIdOwnerTypeHeaders
            ) async throws(Datadog.Failure) -> HTTP.Reply.Message<DatadogContracts10.V2.Security.Ownership.Reply.GetResourceIdOwnerTypeHeaders, Datadog.OwnershipInferenceResponse>
            func feedback(
                resourceId: String,
                ownerType: String,
                _ request: DatadogContracts10.V2.Security.Ownership.Request.Feedback
            ) async throws(Datadog.Failure) -> Datadog.OwnershipFeedbackResponse
        }
    }
}

extension DatadogContracts10.V2.Security.Ownership: HTTP.Interface {}

extension DatadogContracts10.V2.Security.Ownership.GetResourceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/ownership"
        \.resourceId
    }
}

extension DatadogContracts10.V2.Security.Ownership.GetResourceIdOwnerType: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/security/ownership/{}/history")
        "api/v2/security/ownership"
        \.resourceId
        \.ownerType
        HTTP.Header.record(DatadogContracts10.V2.Security.Ownership.Request.GetResourceIdOwnerTypeHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DatadogContracts10.V2.Security.Ownership.Reply.GetResourceIdOwnerTypeHeaders>,
                HTTP.Reply.JSON<Datadog.OwnershipInferenceResponse.Codec>
            >,
            Datadog.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DatadogContracts10.V2.Security.Ownership.Reply.GetResourceIdOwnerTypeHeaders.self), HTTP.Reply.JSON(Datadog.OwnershipInferenceResponse.coder)),
            or: Datadog.Failure.refusal
        )
    }
}

extension DatadogContracts10.V2.Security.Ownership.Feedback: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security/ownership"
        \.resourceId
        \.ownerType
        "feedback"
        HTTP.Body.json(DatadogContracts10.V2.Security.Ownership.Request.Feedback.self)
    }
}

extension DatadogContracts10.V2.Security.Ownership {
    public enum Request {}
}

extension DatadogContracts10.V2.Security.Ownership.Request {
    public struct GetResourceIdOwnerTypeHeaders: Hashable, HTTP.Header.Record {
        public var ifNoneMatch: String?

        public init(ifNoneMatch: String? = nil) {
            self.ifNoneMatch = ifNoneMatch
        }
    }
}

extension DatadogContracts10.V2.Security.Ownership.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Feedback: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OwnershipFeedbackRequestData

        public init(data: Datadog.OwnershipFeedbackRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Security.Ownership {
    public enum Reply {}
}

extension DatadogContracts10.V2.Security.Ownership.Reply {
    public struct GetResourceIdOwnerTypeHeaders: Hashable, HTTP.Header.Record {
        public var cacheControl: String?
        public var eTag: String?

        public init(cacheControl: String? = nil, eTag: String? = nil) {
            self.cacheControl = cacheControl
            self.eTag = eTag
        }
    }
}

extension DatadogContracts10.V2.Security.Ownership.Request.GetResourceIdOwnerTypeHeaders {
    public static var names: [String] { ["If-None-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifNoneMatch: values.ifNoneMatch)
    }

    public var values: Values { .init(ifNoneMatch: ifNoneMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DatadogContracts10.V2.Security.Ownership.Request.GetResourceIdOwnerTypeHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("If-None-Match")
        public var ifNoneMatch: String?

        public init(ifNoneMatch: String? = nil) {
            self.ifNoneMatch = ifNoneMatch
        }
    }
}

extension DatadogContracts10.V2.Security.Ownership.Reply.GetResourceIdOwnerTypeHeaders {
    public static var names: [String] { ["Cache-Control", "ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cacheControl: values.cacheControl, eTag: values.eTag)
    }

    public var values: Values { .init(cacheControl: cacheControl, eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DatadogContracts10.V2.Security.Ownership.Reply.GetResourceIdOwnerTypeHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("Cache-Control")
        public var cacheControl: String?
        @Named("ETag")
        public var eTag: String?

        public init(cacheControl: String? = nil, eTag: String? = nil) {
            self.cacheControl = cacheControl
            self.eTag = eTag
        }
    }
}
