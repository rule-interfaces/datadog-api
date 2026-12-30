public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableResultV2: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TableResultV2Data?

        public init(data: Datadog.TableResultV2Data? = nil) {
            self.data = data
        }
    }
}
