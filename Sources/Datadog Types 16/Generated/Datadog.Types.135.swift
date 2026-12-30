public import Coder
public import Datadog_Types_1
public import Datadog_Types_9
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllocationExposureScheduleData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AllocationExposureSchedule
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.AllocationExposureScheduleData.TypeValue

        public init(attributes: Datadog.AllocationExposureSchedule, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .allocationExposureSchedules
        }

        private init(attributes: Datadog.AllocationExposureSchedule, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.AllocationExposureScheduleData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AllocationExposureScheduleData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AllocationExposureScheduleData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allocationExposureSchedules = "allocation_exposure_schedules"
    }
}
