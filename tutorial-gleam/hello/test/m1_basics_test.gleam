import m1/basics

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
