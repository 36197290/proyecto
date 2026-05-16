function resultado = consultarDatoA()
    conexion = database('mySQLA', 'root', 'mendez');
    if isempty(conexion.Message)
        query = 'SELECT * FROM dato';
        % En las versiones modernas de MATLAB se usa fetch(conexion, query)
        resultado = fetch(conexion, query); 
        close(conexion);
    else
        %CAMBIAR ESTE CODIGO POR LO QUE SE TOMO LA CAPTURA EN CLASE
        resultado = [];
        disp(conexion.Message);
    end
    clear conexion query;
end