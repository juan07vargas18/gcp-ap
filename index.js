const express = require('express');
const app = express();
const PORT = process.env.PORT || 8080 //buscar porque requiere la variable port GCR


app.get('/', (row, res) => {
    res.json({ mensaje: "API funcionando en Cloud Run 🚀", status: "ok" });
});

app.listen(PORT, () => {
    console.log(`Servidor escuchando en puerto ${PORT}`);
});