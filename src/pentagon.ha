use fmt;
use math::random;
use time;



let rng: random::random = 0;

fn random_range(min: i64, max: i64) i64 = {
	return min + random::u64n(&rng, (max - min + 1): u64): i64;
};


export fn main() void = {
    rng = random::init(time::now(time::clock::REALTIME).nsec: u64);
    let progress: i64 = 0;

    for (progress < 100) {
        let limit: i64 = progress + 20;

        if (limit > 100) {
            limit = 100;
        };

        progress = random_range(progress + 1, limit);

        fmt::printfln("Pentagon hack progress: {}%", progress)!;

        time::sleep(1 * time::SECOND);
    };

    if (random_range(1, 30) > 20) {
        fmt::println("Pentagon hack: Completed successfully.")!;

    } else {
        fmt::println("Pentagon hack: Failed.")!;
    };
};
