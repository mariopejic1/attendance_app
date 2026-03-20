namespace backend.DTOs;

public class AttendanceDto {
    public string FirstName { get; set; } = string.Empty;
    public string LastName { get; set; } = string.Empty;
    public double Latitude { get; set; }
    public double Longitude { get; set; }
}