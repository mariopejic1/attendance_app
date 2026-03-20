namespace backend.Models;

public class Attendance {
    public int Id { get; set; }
    public string FirstName { get; set; } = string.Empty;
    public string LastName { get; set; } = string.Empty;
    public DateTime Timestamp { get; set; } = DateTime.Now; 
    public double Latitude { get; set; }
    public double Longitude { get; set; }
}