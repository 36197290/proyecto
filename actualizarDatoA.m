function actualizarDatoA(idDato, valorX, valorY, idUsuario)
    conexion = database('mySQLA', 'root', 'mendez');
    if isempty(conexion.Message)
        % Aquí cambiamos ID_DATO por ID
        query = sprintf("UPDATE dato SET ESTADO=1, VALOE_X=%.2f, VALOR_Y=%.2f, ID_USUARIO=%d WHERE ID=%d", valorX, valorY, idUsuario, idDato);
        execute(conexion, query);
        close(conexion);
        disp('¡Dato actualizado con éxito!');
    end
    clear conexion query;
end