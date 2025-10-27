using System.IO;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Mvc;
using Microsoft.Azure.WebJobs;
using Microsoft.Azure.WebJobs.Extensions.Http;
using Microsoft.AspNetCore.Http;
using Microsoft.Extensions.Logging;

namespace Company.Function
{
    public static class AzureHttpFunction
    {
        [FunctionName("AzureHttpFunction")]
        public static async Task<IActionResult> Run(
            [HttpTrigger(AuthorizationLevel.Function, "get", "post", Route = null)] HttpRequest req,
            ILogger log)
        {
            log.LogInformation("C# HTTP trigger function executed.");

            string name = req.Query["name"];

            string requestBody = await new StreamReader(req.Body).ReadToEndAsync();
            if (string.IsNullOrEmpty(name))
            {
                dynamic data = Newtonsoft.Json.JsonConvert.DeserializeObject(requestBody);
                name = data?.name;
            }

            string responseMessage = string.IsNullOrEmpty(name)
                ? "This Azure HTTP triggered function executed successfully. Send a name in the query string or request body for a personalized response."
                : $"Greetings, {name}! This Azure HTTP triggered function executed successfully.";

            return new OkObjectResult(responseMessage);
        }
    }
}