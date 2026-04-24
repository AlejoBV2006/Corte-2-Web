const express = require('express');
const { Pool } = require('pg');
const path = require('path');
const multer = require('multer');
require('dotenv').config();

const app = express();
const port = 3000;

const pool = new Pool({
    user: process.env.DB_USER,
    host: process.env.DB_HOST,
    database: process.env.DB_DATABASE,
    password: process.env.DB_PASSWORD,
    port: process.env.DB_PORT
});

app.set('view engine', 'ejs');
app.set('views', path.join(__dirname, 'views'));
app.use(express.urlencoded({ extended: false }));
app.use(express.static('public'));

const storage = multer.diskStorage({
    destination: 'public/uploads/', 
    filename: (req, file, cb) => {
        cb(null, Date.now() + path.extname(file.originalname)); 
    }
});

const upload = multer({ storage: storage });

app.get('/', async (req, res) => {
    try {
        const page = parseInt(req.query.page) || 1; 
        const limit = 8;
        const offset = (page - 1) * limit;

        const totalRes = await pool.query('SELECT COUNT(*) FROM estudiantes');
        const totalEstudiantes = parseInt(totalRes.rows[0].count);
        const totalPages = Math.ceil(totalEstudiantes / limit);

        const estudiantesQuery = `
            SELECT e.*, p.nombre as nombre_profesion 
            FROM estudiantes e
            LEFT JOIN profesiones p ON e.profesion = p.codigo
            ORDER BY e.codigo ASC
            LIMIT $1 OFFSET $2
        `;
        
        const estudiantes = await pool.query(estudiantesQuery, [limit, offset]);
        
        const paises = await pool.query('SELECT * FROM paises ORDER BY nombre ASC');
        const tiposangre = await pool.query('SELECT * FROM tiposangre ORDER BY nombre ASC');
        const profesiones = await pool.query('SELECT * FROM profesiones ORDER BY nombre ASC');
        const ciudades = await pool.query('SELECT * FROM ciudades ORDER BY nombre ASC');

        res.render('index', { 
            estudiantes: estudiantes.rows,
            paises: paises.rows,
            tiposangre: tiposangre.rows,
            profesiones: profesiones.rows,
            ciudades: ciudades.rows,
            currentPage: page,
            totalPages: totalPages
        });
    } catch (err) {
        console.error(err);
        res.status(500).send("Error");
    }
});

app.post('/save', upload.single('foto'), async (req, res) => {
    const { nombre1, apellido1, correo, nacionalidad, tiposangre, profesion, ciudadtrabaja, observacion } = req.body;
    const fotoPath = req.file ? `/uploads/${req.file.filename}` : null;

    try {
        await pool.query(
            `INSERT INTO estudiantes 
            (nombre1, apellido1, correo, nacionalidad, tiposangre, profesion, ciudadtrabaja, observacion, foto) 
            VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9)`,
            [nombre1, apellido1, correo, nacionalidad, tiposangre, profesion, ciudadtrabaja, observacion, fotoPath]
        );
        res.redirect('/');
    } catch (err) {
        console.error(err);
        res.status(500).send("Error al guardar");
    }
});

app.get('/delete/:id', async (req, res) => {
    const { id } = req.params;
    try {
        await pool.query('DELETE FROM estudiantes WHERE codigo = $1', [id]);
        res.redirect('/');
    } catch (err) {
        res.send("Error al eliminar");
    }
});

app.post('/update', upload.single('foto'), async (req, res) => {
    const { 
        codigo, nombre1, apellido1, correo, nacionalidad, 
        tiposangre, profesion, ciudadtrabaja, observacion 
    } = req.body;

    try {
        let query;
        let params;

        if (req.file) {
            const fotoRuta = `/uploads/${req.file.filename}`;
            query = `UPDATE estudiantes SET 
                        nombre1 = $1, apellido1 = $2, correo = $3, 
                        nacionalidad = $4, tiposangre = $5, profesion = $6, 
                        ciudadtrabaja = $7, observacion = $8, foto = $9 
                     WHERE codigo = $10`;
            params = [nombre1, apellido1, correo, nacionalidad, tiposangre, profesion, ciudadtrabaja, observacion, fotoRuta, codigo];
        } else {
            query = `UPDATE estudiantes SET 
                        nombre1 = $1, apellido1 = $2, correo = $3, 
                        nacionalidad = $4, tiposangre = $5, profesion = $6, 
                        ciudadtrabaja = $7, observacion = $8 
                     WHERE codigo = $9`;
            params = [nombre1, apellido1, correo, nacionalidad, tiposangre, profesion, ciudadtrabaja, observacion, codigo];
        }

        await pool.query(query, params);
        res.redirect('/');
    } catch (err) {
        console.error("Error en update:", err);
        res.status(500).send("Error al actualizar el registro");
    }
});

app.listen(port, () => console.log(`Server running on http://127.0.0.1:${port}`));