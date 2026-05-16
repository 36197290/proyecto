function insertarDatoA(valorX, valorY, idUsuario)
    conexion = database('mySQLA', 'root', '2005812');
    if isempty(conexion.Message)
        % Asegúrate de que los nombres de columnas coincidan con tu Workbench
        query = sprintf("INSERT INTO dato (ESTADO, VALOE_X, VALOR_Y, ID_USUARIO) VALUES (1, %.2f, %.2f, %d)", valorX, valorY, idUsuario);
        execute(conexion, query);
        close(conexion);
        disp('Dato insertado correctamente.');
    else
        disp(conexion.Message);
    end
    clear conexion query;
end

