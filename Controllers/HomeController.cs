using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using u23525275_HW02.Models;

namespace u23525275_HW02.Controllers
{
    public class HomeController : Controller
    {
        public static String typeFilter = "Reset";
        public static int minFilter = 0;
        public static int maxFilter = 100;


        private DefaultDataService dataService = new DefaultDataService();

        public ActionResult Pets()
        {
            StudentRecordsVM studentRecords = null;
            if (HomeController.typeFilter != null)
            {
                studentRecords = new StudentRecordsVM
                {
                    Students = dataService.Get(),
                    Images = dataService.getAllImages()
                };

            }
            else
            {
                studentRecords = new StudentRecordsVM
                {
                    Students = dataService.getAllStudentsByMarkRange(minFilter, maxFilter),
                    Images = dataService.getAllImages()
                };
            }


            return View(studentRecords);
        }

        public ActionResult SetGradeFilter(String gradeSymbol)
        {
            MarkRange range = DefaultDataService.markRanges.FirstOrDefault(r => r.Symbol == gradeSymbol);
            if (range != null)
            {
                HomeController.minFilter = range.MinOfRange;
                HomeController.maxFilter = range.MaxOfRange;
            }
            else
            {
                HomeController.minFilter = 0;
                HomeController.maxFilter = 100;
            }
            return RedirectToAction("Index");
        }

        public ActionResult SetGenderFilter(String gender)
        {
            HomeController.genderFilter = gender;
            return RedirectToAction("Index");
        }
        public ActionResult Index()
        {
            return View();
        }
        public ActionResult Pets()
        {
            return View();
        }

        public ActionResult Post()
        {
            return View();
        }

        public ActionResult Donate()
        {
            return View();
        }
    }
}