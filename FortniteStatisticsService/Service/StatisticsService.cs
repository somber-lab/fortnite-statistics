namespace FortniteStatisticsService.Service
{
    public class StatisticsService : IStatisticsService
    {
        private readonly ContextDb _contextDB;
        private readonly ISettingsService _settingsService;
        private readonly IFortniteApi _fortniteApi;

        private int _intervalService;
        private int _intervalUsers;

        public StatisticsService(ISettingsService settingsService, ContextDb contextDB, IFortniteApi fortniteApi) {
            _settingsService = settingsService;
            _contextDB = contextDB;
            _fortniteApi = fortniteApi;

            _intervalService = int.TryParse(_settingsService.GetValue("intervalService"), out int resultIntervalService) ? resultIntervalService : 2000;
            _intervalUsers = int.TryParse(_settingsService.GetValue("intervalUsers"), out int resultIntervalUser) ? resultIntervalUser : 5000;  
        }

        public void Run()
        {
            MiComponente miComponente = new MiComponente();
            miComponente.MetodoDeMiComponente();


            while (true)
            {
                // Obtiene los usuarios activos
                var usersQueue = _contextDB.UserModelEntity?.Where(e => e.Active == 1).ToList();

                if (usersQueue == null || usersQueue.Count == 0)
                {
                    Console.WriteLine("No hay usuarios activos.");
                } else
                {
                    Console.WriteLine("Usuarios activos: " + usersQueue.Count);

                    // Procesa los usuarios
                    usersQueue.ForEach(user =>
                    {
                        try
                        {
                            processUser(user);
                        }
                        catch (Exception e)
                        {
                            Console.WriteLine("Error: " + e.Message);         
                        }

                    });

                }

                // Espera el intervalo de tiempo
                Thread.Sleep(_intervalService);
            }

        }

        // Almacena las estadísticas de un usuario en la base de datos
        private void processUser(UserModel user)
        {
            var userData = _fortniteApi.GetStatisticsUser(user.Username).Result;
            if (userData != null && userData.status == 200)
            {
                var userStatistics = new StatisticsModel
                {
                    UserId = user.Id,
                    JsonData = userData.data
                };

                _contextDB.StatiscsEntity.Add(userStatistics);
                _contextDB.SaveChanges();

                // Espera el intervalo de tiempo    
                Thread.Sleep(_intervalUsers);
            }
        }           

    }
}
