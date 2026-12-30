public import Coder
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20
import Form_IETF_RFC_4122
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

extension DatadogContracts7.V2.DataCapture {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Overrides: Overrides.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts7.V2.DataCapture.Overrides.Request.Create) async throws(Datadog.Failure) -> Datadog.AiGatewayCaptureOverrideResponse
            func replace(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts7.V2.DataCapture.Overrides.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.AiGatewayCaptureOverrideResponse
            func delete(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: DatadogContracts7.V2.DataCapture.Overrides.Request.Delete) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts7.V2.DataCapture.Overrides: HTTP.Interface {}

extension DatadogContracts7.V2.DataCapture.Overrides.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/data-capture/overrides"
        HTTP.Body.json(DatadogContracts7.V2.DataCapture.Overrides.Request.Create.self)
    }
}

extension DatadogContracts7.V2.DataCapture.Overrides.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/data-capture/overrides"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts7.V2.DataCapture.Overrides.Request.Replace.self)
    }
}

extension DatadogContracts7.V2.DataCapture.Overrides.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/data-capture/overrides"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts7.V2.DataCapture.Overrides.Request.Delete.self)
    }
}

extension DatadogContracts7.V2.DataCapture.Overrides {
    public enum Request {}
}

extension DatadogContracts7.V2.DataCapture.Overrides.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayCaptureCreateRequestData

        public init(data: Datadog.AiGatewayCaptureCreateRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts7.V2.DataCapture.Overrides.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayCaptureUpdateRequestData

        public init(data: Datadog.AiGatewayCaptureUpdateRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts7.V2.DataCapture.Overrides.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayCaptureDeleteRequestData

        public init(data: Datadog.AiGatewayCaptureDeleteRequestData) {
            self.data = data
        }
    }
}
