import simplifile

pub fn read_file(path: String) -> String {
  let assert Ok(content) = simplifile.read(from: path)
  content
}

pub fn read_file_stream() -> Nil {
  Nil
}
