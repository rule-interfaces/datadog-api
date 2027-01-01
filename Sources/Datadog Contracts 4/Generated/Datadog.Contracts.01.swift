public import Coder
public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_22
public import Datadog_Types_23
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts4.V2.FeatureFlags.Environments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Allocations: Allocations.Interface, Sendable {
        public protocol Interface {
            func create(
                featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Request.Create
            ) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Reply.CreateReply>
            func replace(
                featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Request.ReplaceQuery,
                _ request: DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Request.Replace
            ) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Reply.ReplaceReply>
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags.Environments.Allocations: HTTP.Interface {}

extension DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/feature-flags"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "environments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "allocations"
        HTTP.Body.json(DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Reply.CreateReply>>, Datadog.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Reply.CreateReply.coder), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/feature-flags"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "environments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "allocations"
        HTTP.Query.form(DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Request.ReplaceQuery.self)
        HTTP.Body.json(DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Reply.ReplaceReply>>, Datadog.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Reply.ReplaceReply.coder), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts4.V2.FeatureFlags.Environments.Allocations {
    public enum Request {}
}

extension DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AllocationDataRequest

        public init(data: Datadog.AllocationDataRequest) {
            self.data = data
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form::Form.Coded {
        public var defaultVariantKey: String?

        public init(defaultVariantKey: String? = nil) {
            self.defaultVariantKey = defaultVariantKey
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AllocationDataRequest]

        public init(data: [Datadog.AllocationDataRequest]) {
            self.data = data
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags.Environments.Allocations {
    public enum Reply {}
}

extension DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Reply {
    public enum CreateReply: Hashable, Sendable {
        case created(Datadog.AllocationResponse)
        case accepted(Datadog.FeatureFlagApprovalRequiredResponse)
    }
}

extension DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Reply {
    public enum ReplaceReply: Hashable, Sendable {
        case ok(Datadog.ListAllocationsResponse)
        case created(Datadog.FeatureFlagSuggestionResponse)
    }
}

extension DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Reply.CreateReply {
    static var coder: HTTP.Reply.Cases<DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Reply.CreateReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 201: .created(try HTTP.Reply.JSON(Datadog.AllocationResponse.coder).parse(&reply))
                case 202: .accepted(try HTTP.Reply.JSON(Datadog.FeatureFlagApprovalRequiredResponse.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Reply.CreateReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.created(let value), 201): try HTTP.Reply.JSON(Datadog.AllocationResponse.coder).serialize(value, into: &reply)
                case (.accepted(let value), 202): try HTTP.Reply.JSON(Datadog.FeatureFlagApprovalRequiredResponse.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}

extension DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Reply.ReplaceReply {
    static var coder: HTTP.Reply.Cases<DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Reply.ReplaceReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(Datadog.ListAllocationsResponse.coder).parse(&reply))
                case 201: .created(try HTTP.Reply.JSON(Datadog.FeatureFlagSuggestionResponse.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Reply.ReplaceReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(Datadog.ListAllocationsResponse.coder).serialize(value, into: &reply)
                case (.created(let value), 201): try HTTP.Reply.JSON(Datadog.FeatureFlagSuggestionResponse.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}
