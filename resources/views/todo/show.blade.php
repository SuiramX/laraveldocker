@extends('layouts.app')

@section('header')
    <h1>View a Todo</h1>
    <a href="{{route('todo.index')}}"> Retour à ma todolist</a>
@endsection


@section('content')
    <div class="d-flex justify-content-center">

    
        <div class="card" style="width: 18rem;">
            <img src="https://cdn-icons-png.flaticon.com/512/4345/4345800.png" class="card-img-top" alt="...">
            <div class="card-body">
            <h5 class="card-title">{{  $todo->name }}</h5>
            <h5 class="card-text">{{  $todo->description }}</h5>
            <a href="{{ route('todo.index') }}" class="btn btn-primary">Go back to list</a>
            <a href='{{ route('todo.edit', ['todo' => $todo->id]) }}'>
                <button type="button" class="btn btn-primary">
                    Edit the Todo
                </button>
            </a>
        </div>
    </div>

@endsection

@section('footer')
😗
@endsection