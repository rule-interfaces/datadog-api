public import Coder
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_15
public import Datadog_Types_19
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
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

extension DatadogContracts4.V2.FeatureFlags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Variants: Variants.Interface, Sendable {
        public protocol Interface {
            func create(
                featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts4.V2.FeatureFlags.Variants.Request.CreateQuery,
                _ request: DatadogContracts4.V2.FeatureFlags.Variants.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.VariantResponse
            func update(
                featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                variantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts4.V2.FeatureFlags.Variants.Request.UpdateQuery,
                _ request: DatadogContracts4.V2.FeatureFlags.Variants.Request.Update
            ) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
            func delete(
                featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                variantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts4.V2.FeatureFlags.Variants.Request.DeleteQuery
            ) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags.Variants: HTTP.Interface {}

extension DatadogContracts4.V2.FeatureFlags.Variants.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/feature-flags"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "variants"
        HTTP.Query.form(DatadogContracts4.V2.FeatureFlags.Variants.Request.CreateQuery.self)
        HTTP.Body.json(DatadogContracts4.V2.FeatureFlags.Variants.Request.Create.self)
    }
}

extension DatadogContracts4.V2.FeatureFlags.Variants.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/feature-flags"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "variants"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts4.V2.FeatureFlags.Variants.Request.UpdateQuery.self)
        HTTP.Body.json(DatadogContracts4.V2.FeatureFlags.Variants.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts4.V2.FeatureFlags.Variants.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/feature-flags"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "variants"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts4.V2.FeatureFlags.Variants.Request.DeleteQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts4.V2.FeatureFlags.Variants {
    public enum Request {}
}

extension DatadogContracts4.V2.FeatureFlags.Variants.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var creationSource: DatadogContracts4.V2.FeatureFlags.Variants.Request.CreateQuery.CreationSource?

        public init(creationSource: DatadogContracts4.V2.FeatureFlags.Variants.Request.CreateQuery.CreationSource? = nil) {
            self.creationSource = creationSource
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags.Variants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateVariantData

        public init(data: Datadog.CreateVariantData) {
            self.data = data
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags.Variants.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var creationSource: DatadogContracts4.V2.FeatureFlags.Variants.Request.UpdateQuery.CreationSource?

        public init(creationSource: DatadogContracts4.V2.FeatureFlags.Variants.Request.UpdateQuery.CreationSource? = nil) {
            self.creationSource = creationSource
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags.Variants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdateVariantData

        public init(data: Datadog.UpdateVariantData) {
            self.data = data
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags.Variants.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        public var creationSource: DatadogContracts4.V2.FeatureFlags.Variants.Request.DeleteQuery.CreationSource?

        public init(creationSource: DatadogContracts4.V2.FeatureFlags.Variants.Request.DeleteQuery.CreationSource? = nil) {
            self.creationSource = creationSource
        }
    }
}

extension DatadogContracts4.V2.FeatureFlags.Variants.Request.CreateQuery.CreationSource {
    public var description: String { rawValue }
}

extension DatadogContracts4.V2.FeatureFlags.Variants.Request.CreateQuery {
    public enum CreationSource: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case ui = "UI"
        case mcp = "MCP"
        case tf = "TF"
    }
}

extension DatadogContracts4.V2.FeatureFlags.Variants.Request.UpdateQuery.CreationSource {
    public var description: String { rawValue }
}

extension DatadogContracts4.V2.FeatureFlags.Variants.Request.UpdateQuery {
    public enum CreationSource: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case ui = "UI"
        case mcp = "MCP"
        case tf = "TF"
    }
}

extension DatadogContracts4.V2.FeatureFlags.Variants.Request.DeleteQuery.CreationSource {
    public var description: String { rawValue }
}

extension DatadogContracts4.V2.FeatureFlags.Variants.Request.DeleteQuery {
    public enum CreationSource: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case ui = "UI"
        case mcp = "MCP"
        case tf = "TF"
    }
}
