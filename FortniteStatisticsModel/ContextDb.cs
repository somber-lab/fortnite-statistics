using FortniteStatisticsModel.Model;
using Microsoft.EntityFrameworkCore;
using Settings.Service;

namespace FortniteStatisticsModel
{
    public class ContextDb : DbContext
    {
        private readonly ISettingsService _settingsService;

        public DbSet<UserModel>? UserModelEntity { get; set; }
        public DbSet<StatisticsModel>? StatiscsEntity { get; set; }

        public ContextDb(ISettingsService settingsService)
        {
            _settingsService = settingsService;
        }   

        protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder)
        {
            base.OnConfiguring(optionsBuilder);
            var connectionString = _settingsService.GetValue("connectionString");
            optionsBuilder.UseMySql(connectionString, ServerVersion.AutoDetect(connectionString));
        }   


    }
}
