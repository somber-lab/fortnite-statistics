
using System.ComponentModel.DataAnnotations.Schema;

namespace FortniteStatisticsModel.Model
{
    [Table("user")]
    public class UserModel
    {
        [Column("ID")]
        public int Id { get; set; }

        [Column("username")]
        public string Username { get; set; }

        [Column("active")]
        public int Active { get; set; }
 
    }
}
