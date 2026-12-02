import m1/basics

pub fn celsius_to_fahrenheit_test() {
  assert basics.celsius_to_fahrenheit(0.0) == 32.0
  assert basics.celsius_to_fahrenheit(100.0) == 212.0
}

pub fn average_test() {
  assert basics.average(2, 3) == 2.5
}

pub fn greeting_test() {
  assert basics.greeting("Gleam") == "Hello, Gleam!"
}

pub fn add_test() {
  assert basics.add(2, 3) == 5
}

pub fn is_even_test() {
  assert basics.is_even(4)
  assert !basics.is_even(7)
}
