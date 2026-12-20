use qtbridge::{QApp, qobject};

#[derive(Default)]
pub struct Factorizer {
    factors: Vec<i32>,
}

#[qobject]
impl Factorizer {
    qproperty!("factors", Member = factors, Notify = factors_changed);

    #[qsignal]
    fn factors_changed(&mut self);

    #[qslot]
    fn factorize(&mut self, number: i32) {
        let mut rest = number;
        let mut divisor = 2;
        self.factors.clear();
        while divisor <= rest / divisor {
            while rest % divisor == 0 {
                self.factors.push(divisor);
                rest /= divisor;
            }
            divisor += 1;
        }
        if rest > 1 {
            self.factors.push(rest);
        }
        self.factors_changed();
    }
}

fn main() {
    QApp::new()
        .register::<Factorizer>()
        .load_qml(include_bytes!("Main.qml"))
        .run();
}
