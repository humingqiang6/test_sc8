import React, { useState } from 'react';

const Contador = () => {
  const [contador, setContador] = useState(0);

  const incrementar = () => {
    setContador(contador + 1);
  };

  const decrementar = () => {
    setContador(contador - 1);
  };

  const zerar = () => {
    setContador(0);
  };

  return (
    <div>
      <h2>Contador</h2>
      <p>Valor atual: {contador}</p>
      <button onClick={incrementar}>Incrementar</button>
      <button onClick={decrementar} style={{ marginLeft: '10px' }}>Decrementar</button>
      <button onClick={zerar} style={{ marginLeft: '10px' }}>Zerar</button>
    </div>
  );
};

export default Contador;