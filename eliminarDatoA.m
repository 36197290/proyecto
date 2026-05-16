function eliminarDatoA(idDato)
    conexion = database('mySQLA', 'root', 'mendez');
        query = sprintf('delete dato SET ESTADO=%d, where ID_DATO=%d',0, idDato);
        execute(conexion, query);
        close(conexion);
        clear conexion query
    end
    