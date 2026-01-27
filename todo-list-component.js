import React, { useState } from 'react';

const TodoList = () => {
  const [todos, setTodos] = useState([]);
  const [inputValue, setInputValue] = useState('');

  const addTodo = () => {
    if (inputValue.trim()) {
      setTodos([...todos, { id: Date.now(), text: inputValue, completed: false }]);
      setInputValue('');
    }
  };

  const toggleTodo = (id) => {
    setTodos(todos.map(todo =>
      todo.id === id ? { ...todo, completed: !todo.completed } : todo
    ));
  };

  const deleteTodo = (id) => {
    setTodos(todos.filter(todo => todo.id !== id));
  };

  return (
    <div style={{ padding: '20px', maxWidth: '400px' }}>
      <h1>Список дел</h1>
      
      <div style={{ marginBottom: '20px' }}>
        <input
          type="text"
          value={inputValue}
          onChange={(e) => setInputValue(e.target.value)}
          onKeyPress={(e) => e.key === 'Enter' && addTodo()}
          placeholder="Добавить новое дело..."
          style={{
            padding: '8px',
            marginRight: '10px',
            width: '70%',
            fontSize: '16px'
          }}
        />
        <button
          onClick={addTodo}
          style={{
            padding: '8px 16px',
            fontSize: '16px',
            cursor: 'pointer'
          }}
        >
          Добавить
        </button>
      </div>

      <ul style={{ listStyle: 'none', padding: 0 }}>
        {todos.map(todo => (
          <li
            key={todo.id}
            style={{
              padding: '10px',
              marginBottom: '5px',
              backgroundColor: '#f4f4f4',
              display: 'flex',
              alignItems: 'center',
              justifyContent: 'space-between'
            }}
          >
            <span
              style={{
                textDecoration: todo.completed ? 'line-through' : 'none',
                color: todo.completed ? '#888' : '#000'
              }}
            >
              {todo.text}
            </span>
            <div>
              <button
                onClick={() => toggleTodo(todo.id)}
                style={{
                  padding: '4px 8px',
                  marginRight: '5px',
                  cursor: 'pointer'
                }}
              >
                {todo.completed ? 'Отменить' : 'Выполнить'}
              </button>
              <button
                onClick={() => deleteTodo(todo.id)}
                style={{
                  padding: '4px 8px',
                  cursor: 'pointer',
                  backgroundColor: '#ff4444',
                  color: 'white',
                  border: 'none'
                }}
              >
                Удалить
              </button>
            </div>
          </li>
        ))}
      </ul>

      {todos.length === 0 && (
        <p style={{ color: '#888', textAlign: 'center' }}>
          Список дел пуст
        </p>
      )}
    </div>
  );
};

export default TodoList;