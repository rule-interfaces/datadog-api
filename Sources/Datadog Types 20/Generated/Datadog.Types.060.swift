public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllocationDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.UpsertAllocationRequest
        public let type: Datadog.AllocationDataRequest.TypeValue

        public init(attributes: Datadog.UpsertAllocationRequest) {
            self.attributes = attributes
            self.type = .allocations
        }

        private init(attributes: Datadog.UpsertAllocationRequest, type: Datadog.AllocationDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AllocationDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AllocationDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allocations
    }
}
