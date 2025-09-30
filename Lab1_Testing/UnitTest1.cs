using AnalaizerClassLibrary;
using Microsoft.VisualStudio.TestTools.UnitTesting;
using System;

namespace Lab1_Testing
{
    [TestClass]
    public class UnitTest1
    {

        public TestContext TestContext { get; set; }

        [TestMethod]
        public void TestMethod1()
        {
            AnalaizerClass.expression = "1+2";
            string res = AnalaizerClass.RunEstimate();
            Assert.AreEqual("3", res);

        }

        [TestMethod]
        [DataSource("System.Data.SqlClient",
    "Data Source=(localdb)\\MSSQLLocalDB;Initial Catalog=DB_Lab1Testing;Integrated Security=True;Connect Timeout=30;Encrypt=False;",
    "TestData",
    DataAccessMethod.Sequential)]
        public void IsOperator_InputString_ReturnsResult_FromDB()
        {
            string expression = TestContext.DataRow["Expression"].ToString();
            string expected = TestContext.DataRow["Result"].ToString();
            AnalaizerClass.expression = expression;
            string actual = AnalaizerClass.RunEstimate();
            Assert.AreEqual(expected, actual);
        }
    }
}
