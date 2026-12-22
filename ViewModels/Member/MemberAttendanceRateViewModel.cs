namespace Sym_Connect__Capstone2_.ViewModels.Member
{
    public class MemberAttendanceRateViewModel
    {
        public int? memberId { get; set; }
        public string FullName { get; set; }
        public int PresentCount { get; set; }
        public int AbsentsCount { get; set; }
        public int LateCount { get; set; }
        public int Total { get; set; }
        public double Percentage { get; set; }

    }
}
