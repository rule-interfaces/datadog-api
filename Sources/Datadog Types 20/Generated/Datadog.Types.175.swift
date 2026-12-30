public import Coder
public import Datadog_Types_1
public import Datadog_Types_16
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllocationDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.Allocation
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.AllocationDataResponse.TypeValue

        public init(attributes: Datadog.Allocation, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .allocations
        }

        private init(attributes: Datadog.Allocation, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.AllocationDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AllocationDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AllocationDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allocations
    }
}
