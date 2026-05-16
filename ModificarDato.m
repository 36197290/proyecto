function ModificarDatoA(valorX, valorY, idUsuario)
    conexion = database('mySQLA', 'root', '3333');
    if isempty(conexion.Message)
        query = sprintf("UPDATE dato SET ESTADO=1, VALOE_X=%.2f, VALOR_Y=%.2f, ID_USUARIO=%d WHERE ID=%d", valorX, valorY, idUsuario, idDato);
        execute(conexion, query);
        close(conexion);
        disp('¡Dato actualizado con éxito!');
    end
    clear conexion query;
    ends