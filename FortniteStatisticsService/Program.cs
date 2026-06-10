
using FortniteApiComponent;
using FortniteStatisticsModel;
using FortniteStatisticsService.Service;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Hosting;
using Settings.Service;

using IHost host = Host.CreateDefaultBuilder(args)
    .ConfigureServices((_, services) =>
        services.AddDbContext<ContextDb>()
                .AddScoped<IStatisticsService, StatisticsService>()     
                .AddScoped<ISettingsService, SettingsService>()
                .AddScoped<IFortniteApi, FortniteApi>() 

    )
    .Build();

IStatisticsService? process = host.Services.GetService<IStatisticsService>();

process.Run();

