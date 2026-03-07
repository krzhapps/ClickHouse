-- Tags: no-fasttest

-- Default precision (backward compatible)
SELECT 'default precision';
SELECT uniqTheta(number) FROM numbers(1000);

-- Explicit default precision should give same result
SELECT 'explicit default';
SELECT uniqTheta(12)(number) FROM numbers(1000);

-- Custom precision values
SELECT 'custom precision';
SELECT uniqTheta(16)(number) FROM numbers(1000);
-- lg_k=5 has high error (~17% relative), just verify it runs and returns a positive estimate
SELECT uniqTheta(5)(number) > 0 FROM numbers(1000);

-- Higher precision should give a more accurate estimate for large sets
SELECT 'accuracy comparison';
SELECT abs(toInt64(uniqTheta(20)(number)) - 1000000) < abs(toInt64(uniqTheta(5)(number)) - 1000000)
FROM numbers(1000000);

-- Error cases: lg_k out of range
SELECT uniqTheta(4)(number) FROM numbers(10); -- { serverError ARGUMENT_OUT_OF_BOUND }
SELECT uniqTheta(27)(number) FROM numbers(10); -- { serverError ARGUMENT_OUT_OF_BOUND }
SELECT uniqTheta(12, 13)(number) FROM numbers(10); -- { serverError NUMBER_OF_ARGUMENTS_DOESNT_MATCH }

-- Variadic with custom precision
SELECT 'variadic';
SELECT uniqTheta(16)(number, number + 1) FROM numbers(1000);

-- State functions with custom precision
SELECT 'state functions';
SELECT finalizeAggregation(uniqThetaState(16)(number)) FROM numbers(500);

-- Multiple arguments, default precision
SELECT 'multiple args default';
SELECT uniqTheta(number, number + 1) FROM numbers(1000);
