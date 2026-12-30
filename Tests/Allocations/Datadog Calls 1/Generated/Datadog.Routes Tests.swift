#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Calls_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts.API.Unstable.Fleet.Agents.Tracers.List.route", expected: 3) { Benchmark.consume(DatadogContracts.API.Unstable.Fleet.Agents.Tracers.List.route) }
            Self.record("DatadogContracts.API.Unstable.Fleet.Schedules.Create.route", expected: 2) { Benchmark.consume(DatadogContracts.API.Unstable.Fleet.Schedules.Create.route) }
            Self.record("DatadogContracts.API.Unstable.Fleet.Schedules.Update.route", expected: 2) { Benchmark.consume(DatadogContracts.API.Unstable.Fleet.Schedules.Update.route) }
            Self.record("DatadogContracts.API.Unstable.Fleet.Schedules.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts.API.Unstable.Fleet.Schedules.Delete.route) }
            Self.record("DatadogContracts.API.Unstable.Fleet.Schedules.Trigger.route", expected: 3) { Benchmark.consume(DatadogContracts.API.Unstable.Fleet.Schedules.Trigger.route) }
            Self.record("DatadogContracts.API.Unstable.Fleet.Tracers.List.route", expected: 2) { Benchmark.consume(DatadogContracts.API.Unstable.Fleet.Tracers.List.route) }
            Self.record("DatadogContracts.API.IpRanges.Get.route", expected: 1) { Benchmark.consume(DatadogContracts.API.IpRanges.Get.route) }
        }
    }
#endif
