#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_14
    import Testing

    extension Allocations {
        @Test
        func `Query of monitors to delete`() {
            let monitors: Datadog.Joined<Int64> = [1, 2]
            Self.record("DatadogContracts14.V1.Monitor.CanDelete.Request.GetQuery.init(monitorIds:)", expected: 0) {
                Benchmark.consume(DatadogContracts14.V1.Monitor.CanDelete.Request.GetQuery(monitorIds: monitors))
            }
        }
    }
#endif
