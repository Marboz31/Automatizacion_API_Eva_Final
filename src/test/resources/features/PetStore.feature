  @Test_Pet
  Feature: Swagger Petstore


    Scenario Outline: Crear orden
      Given la url es <url>
      When creo el orden del pedido mascota con ID <ID> con PetID <idMascota> y quantity <cantidad>
      Then valido el código de respuesta sea <statusCode>
      Examples:
        | url                              | ID  | idMascota | cantidad | statusCode |
        | "https://petstore.swagger.io/v2" | "1" | "1"       | "1"      | 200        |
        | "https://petstore.swagger.io/v2" | "2" | "4"       | "1"      | 200        |
        | "https://petstore.swagger.io/v2" | "3" | "2"       | "3"      | 200        |
        | "https://petstore.swagger.io/v2" | "4" | "8"       | "2"      | 200        |
        | "https://petstore.swagger.io/v2" | "5" | "5"       | "2"      | 200        |


    Scenario Outline: Consultar orden
      Given la url es <url>
      When consulto la orden con OrderId <OrderId>
      Then valido el código de respuesta sea <statusCode>
      Examples:
        | url                              | OrderId | statusCode |
        | "https://petstore.swagger.io/v2" | "1"     | 200        |
        | "https://petstore.swagger.io/v2" | "2"     | 200        |
        | "https://petstore.swagger.io/v2" | "3"     | 200        |
        | "https://petstore.swagger.io/v2" | "4"     | 200        |
        | "https://petstore.swagger.io/v2" | "5"     | 200        |

