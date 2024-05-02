@foreach ($todos as $todo)
    <a href='{{ route('todo.show', ['todo' => $todo->id]) }}'>
    <li class="toto">{{ $todo->id }} {{ $todo->name }}</li>
    </a>
@endforeach