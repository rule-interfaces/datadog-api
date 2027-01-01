public import Coder
public import Datadog_Types
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface

extension DatadogContracts13.V2.Usage.Admin.TemporaryGrantRequests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Grant: Grant.Interface, Sendable {
        public protocol Interface {
            func delete(requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.Usage.Admin.TemporaryGrantRequests.Grant: HTTP.Interface {}

extension DatadogContracts13.V2.Usage.Admin.TemporaryGrantRequests.Grant.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/usage/admin/temporary-grant-requests"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "grant"
    }
}
