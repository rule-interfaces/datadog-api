public import Coder
public import Datadog_Types
public import Datadog_Types_13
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

extension DatadogContracts12.V2.Statuspages.Degradations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Updates: Updates.Interface, Sendable {
        public protocol Interface {
            func update(
                pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                degradationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                updateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: DatadogContracts12.V2.Statuspages.Degradations.Updates.Request.UpdateQuery,
                _ request: DatadogContracts12.V2.Statuspages.Degradations.Updates.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.DegradationUpdate
            func delete(
                pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                degradationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                updateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.Statuspages.Degradations.Updates: HTTP.Interface {}

extension DatadogContracts12.V2.Statuspages.Degradations.Updates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "degradations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "updates"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(DatadogContracts12.V2.Statuspages.Degradations.Updates.Request.UpdateQuery.self)
        HTTP.Body.json(DatadogContracts12.V2.Statuspages.Degradations.Updates.Request.Update.self)
    }
}

extension DatadogContracts12.V2.Statuspages.Degradations.Updates.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/statuspages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "degradations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "updates"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts12.V2.Statuspages.Degradations.Updates {
    public enum Request {}
}

extension DatadogContracts12.V2.Statuspages.Degradations.Updates.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DatadogContracts12.V2.Statuspages.Degradations.Updates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PatchDegradationUpdateRequestData?

        public init(data: Datadog.PatchDegradationUpdateRequestData? = nil) {
            self.data = data
        }
    }
}
