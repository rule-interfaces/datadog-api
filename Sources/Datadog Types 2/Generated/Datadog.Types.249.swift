public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceAttributesInterfaceStatuses: Hashable, Sendable, JSON.Coded {
        public var down: Int64?
        public var off: Int64?
        public var up: Int64?
        public var warning: Int64?

        public init(down: Int64? = nil, off: Int64? = nil, up: Int64? = nil, warning: Int64? = nil) {
            self.down = down
            self.off = off
            self.up = up
            self.warning = warning
        }
    }
}
