import Coder_Macros
public import Datadog_Types
public import Datadog_Types_18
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
import JSON

extension DatadogContracts1.V2.Security.Ownership {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evidence: Evidence.Interface, Sendable {
        public protocol Interface {
            func get(
                resourceId: String,
                ownerType: String,
                _ headers: DatadogContracts1.V2.Security.Ownership.Evidence.Request.GetHeaders
            ) async throws(Datadog.Failure) -> HTTP.Reply.Message<DatadogContracts1.V2.Security.Ownership.Evidence.Reply.GetHeaders, Datadog.OwnershipEvidenceResponse>
        }
    }
}

extension DatadogContracts1.V2.Security.Ownership.Evidence: HTTP.Interface {}

extension DatadogContracts1.V2.Security.Ownership.Evidence.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/ownership"
        \.resourceId
        \.ownerType
        "evidence"
        HTTP.Header.record(DatadogContracts1.V2.Security.Ownership.Evidence.Request.GetHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DatadogContracts1.V2.Security.Ownership.Evidence.Reply.GetHeaders>, HTTP.Reply.JSON<Datadog.OwnershipEvidenceResponse.Codec>>,
            Datadog.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DatadogContracts1.V2.Security.Ownership.Evidence.Reply.GetHeaders.self), HTTP.Reply.JSON(Datadog.OwnershipEvidenceResponse.coder)),
            or: Datadog.Failure.refusal
        )
    }
}

extension DatadogContracts1.V2.Security.Ownership.Evidence {
    public enum Request {}
}

extension DatadogContracts1.V2.Security.Ownership.Evidence.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifNoneMatch: String?

        public init(ifNoneMatch: String? = nil) {
            self.ifNoneMatch = ifNoneMatch
        }
    }
}

extension DatadogContracts1.V2.Security.Ownership.Evidence {
    public enum Reply {}
}

extension DatadogContracts1.V2.Security.Ownership.Evidence.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension DatadogContracts1.V2.Security.Ownership.Evidence.Request.GetHeaders {
    public static var names: [String] { ["If-None-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifNoneMatch: values.ifNoneMatch)
    }

    public var values: Values { .init(ifNoneMatch: ifNoneMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DatadogContracts1.V2.Security.Ownership.Evidence.Request.GetHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("If-None-Match")
        public var ifNoneMatch: String?

        public init(ifNoneMatch: String? = nil) {
            self.ifNoneMatch = ifNoneMatch
        }
    }
}

extension DatadogContracts1.V2.Security.Ownership.Evidence.Reply.GetHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DatadogContracts1.V2.Security.Ownership.Evidence.Reply.GetHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}
