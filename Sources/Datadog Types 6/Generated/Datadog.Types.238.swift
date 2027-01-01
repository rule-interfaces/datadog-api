public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMTimeseriesColumns: Hashable, Sendable, JSON.Coded {
        public var timestamps: [String]
        public var values: [String: [Double]]

        public init(timestamps: [String], values: [String: [Double]]) {
            self.timestamps = timestamps
            self.values = values
        }
    }
}
