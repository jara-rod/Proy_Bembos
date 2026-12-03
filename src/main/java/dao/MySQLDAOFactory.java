
package dao;

import interfaces.SucursalInterface;
import modelos.SucursalModel;

public class MySQLDAOFactory extends DAOFactory {

    @Override
    public SucursalInterface getSucursal() {

        return new SucursalModel();
    }
}
