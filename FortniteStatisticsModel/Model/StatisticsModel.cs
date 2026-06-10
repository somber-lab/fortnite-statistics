
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace FortniteStatisticsModel.Model
{
    [Table("statistics")]
    public class StatisticsModel
    {
        [Key]
        [Column("ID")]
        public int Id { get; set; }

        [Column("user_id")]
        public int UserId { get; set; }

        [Column("json_data")]    
        public string JsonData { get; set; }    

    }
}
