# Локальная заглушка: Ruby 3.2+ убрал Object#tainted?/#untaint,
# а liquid 4.0.3 (из github-pages) их ещё вызывает.
# Нужна только для локального `jekyll serve`; GitHub Pages плагины игнорирует.
class Object
  def tainted?
    false
  end

  def untaint
    self
  end
end unless Object.new.respond_to?(:tainted?)
