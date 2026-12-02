defmodule OpenlibraryTest do
  use ExUnit.Case
  alias Openlibrary.Book

  test "returns invalid_isbn for malformed input or a bad checksum" do
    assert Book.find_by_isbn(nil) == :invalid_isbn
    assert Book.find_by_isbn("978-0-306-40A15-7") == :invalid_isbn
    assert Book.find_by_isbn("978-0-306-40615-8") == :invalid_isbn
  end

  test "uses the normalized ISBN as the request and response key" do
    :meck.new(HTTPoison, [:passthrough, :no_link])
    on_exit(fn -> :meck.unload(HTTPoison) end)

    :meck.expect(HTTPoison, :get!, fn url ->
      assert URI.decode_query(URI.parse(url).query)["bibkeys"] == "ISBN:076243631X"
      %HTTPoison.Response{body: ~s({"ISBN:076243631X":{"title":"A book"}})}
    end)

    assert Book.find_by_isbn("076243631-x") == %{"title" => "A book"}
  end
end
