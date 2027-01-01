public import Datadog_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension DatadogContracts12.V2.SiemHistoricalDetections.Jobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cancel: Cancel.Interface, Sendable {
        public protocol Interface {
            func update(jobId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.SiemHistoricalDetections.Jobs.Cancel: HTTP.Interface {}

extension DatadogContracts12.V2.SiemHistoricalDetections.Jobs.Cancel.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/siem-historical-detections/jobs"
        \.jobId
        "cancel"
    }
}
