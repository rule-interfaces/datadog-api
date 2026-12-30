public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_20
public import IETF_RFC_9562

extension Datadog.Path.V2.FeatureFlags {
    public struct ExposureSchedule: Sendable {
        package let contract: DatadogContracts.API
        package let exposureScheduleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.FeatureFlags {
    public func exposureSchedule(_ exposureScheduleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.FeatureFlags.ExposureSchedule {
        .init(contract: contract, exposureScheduleId: exposureScheduleId)
    }
}

extension Datadog.Path.V2.FeatureFlags.ExposureSchedule {
    public func pause() async throws(Datadog.Failure) -> Datadog.AllocationExposureScheduleResponse {
        try await self.contract.v2.featureFlags.exposureSchedules.pause(exposureScheduleId: self.exposureScheduleId)
    }

    public func resume() async throws(Datadog.Failure) -> Datadog.AllocationExposureScheduleResponse {
        try await self.contract.v2.featureFlags.exposureSchedules.resume(exposureScheduleId: self.exposureScheduleId)
    }

    public func start() async throws(Datadog.Failure) -> Datadog.AllocationExposureScheduleResponse {
        try await self.contract.v2.featureFlags.exposureSchedules.start(exposureScheduleId: self.exposureScheduleId)
    }

    public func stop() async throws(Datadog.Failure) -> Datadog.AllocationExposureScheduleResponse {
        try await self.contract.v2.featureFlags.exposureSchedules.stop(exposureScheduleId: self.exposureScheduleId)
    }
}
