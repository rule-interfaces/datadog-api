public import Coder
public import Datadog_Types
public import Datadog_Types_20
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562

extension DatadogContracts9.V2.FeatureFlags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExposureSchedules: ExposureSchedules.Interface, Sendable {
        public protocol Interface {
            func pause(exposureScheduleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.AllocationExposureScheduleResponse
            func resume(exposureScheduleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.AllocationExposureScheduleResponse
            func start(exposureScheduleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.AllocationExposureScheduleResponse
            func stop(exposureScheduleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.AllocationExposureScheduleResponse
        }
    }
}

extension DatadogContracts9.V2.FeatureFlags.ExposureSchedules: HTTP.Interface {}

extension DatadogContracts9.V2.FeatureFlags.ExposureSchedules.Pause: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/feature-flags/exposure-schedules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "pause"
    }
}

extension DatadogContracts9.V2.FeatureFlags.ExposureSchedules.Resume: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/feature-flags/exposure-schedules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "resume"
    }
}

extension DatadogContracts9.V2.FeatureFlags.ExposureSchedules.Start: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/feature-flags/exposure-schedules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "start"
    }
}

extension DatadogContracts9.V2.FeatureFlags.ExposureSchedules.Stop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/feature-flags/exposure-schedules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "stop"
    }
}
