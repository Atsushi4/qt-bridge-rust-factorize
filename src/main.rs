use qtbridge::{QApp, qobject};

#[derive(Default)]
pub struct Factorizer {
    result: String,
}

#[qobject]
impl Factorizer {
    qproperty!("result", Member = result, Notify = result_changed);

    #[qsignal]
    fn result_changed(&mut self);

    #[qslot]
    fn factorize(&mut self, number: i32) {
        let mut rest = number;
        let mut factors = Vec::new();
        let mut divisor = 2;
        while divisor <= rest / divisor {
            while rest % divisor == 0 {
                factors.push(divisor.to_string());
                rest /= divisor;
            }
            divisor += 1;
        }
        if rest > 1 {
            factors.push(rest.to_string());
        }
        self.result = factors.join(" × ");
        self.result_changed();
    }
}

fn main() {
    QApp::new()
        .register::<Factorizer>()
        .load_qml(include_bytes!("Main.qml"))
        .run();
}
