using System.Configuration;
using System.Threading;
using DevExpress.Internal;
using DevExpress.Xpo;
using DevExpress.Xpo.DB;
using DevExpress.Xpo.Metadata;


namespace DevExpress.Web.Demos {
    public static class XpoHelper {
        public static Session GetNewSession() {
            return new Session(DataLayer);
        }

        public static UnitOfWork GetNewUnitOfWork() {
            return new UnitOfWork(DataLayer);
        }

        private readonly static object _lockObject = new object();

        static object _dataLayer;
        static IDataLayer DataLayer {
            get {
                if(_dataLayer == null) {
                    lock(_lockObject) {
                        if(Thread.VolatileRead(ref _dataLayer) == null) {
                            Thread.VolatileWrite(ref _dataLayer, CreateDataLayer());
                        }
                    }
                }
                return (IDataLayer)_dataLayer;
            }
        }

        static IDataLayer CreateDataLayer() {
            XpoDefault.Session = null;
            XPDictionary dict = new ReflectionDictionary();
            // Note: in a real application, use the AutoCreateOption.SchemaAlreadyExists option
            IDataStore store = XpoDefault.GetConnectionProvider(GetConnectionString(), AutoCreateOption.DatabaseAndSchema);
            dict.GetDataStoreSchema(typeof(XPOData.Task), typeof(XPOData.Employee));
            IDataLayer dl = new ThreadSafeDataLayer(dict, store);
            return dl;
        }

        static string GetConnectionString() {
            string sqlExpressString = ConfigurationManager.ConnectionStrings["XpoDataSourceConnectionString"].ConnectionString;
            string connectionString = Utils.PatchConnectionStrings ? DbEngineDetector.PatchConnectionString(sqlExpressString) : sqlExpressString;
            return connectionString + ";XpoProvider=MSSqlServer";
        }
    }
}
