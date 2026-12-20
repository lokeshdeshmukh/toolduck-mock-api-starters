package com.toolduck.mockstarter

import retrofit2.Response
import retrofit2.http.Body
import retrofit2.http.GET
import retrofit2.http.Header
import retrofit2.http.POST
import retrofit2.http.Path
import retrofit2.http.Query

/**
 * Retrofit 2 interface compatible with ToolDuck Mock API (https://toolduck.in/mock-api/).
 * Generate Kotlin models from any JSON payload via https://toolduck.in/json-to-kotlin/
 */
data class MockUserDto(
    val id: Int,
    val name: String,
    val email: String
)

data class CreateOrderRequest(
    val name: String,
    val amount: Int
)

data class CreateOrderResponse(
    val order_id: String,
    val customer_name: String,
    val status: String
)

interface MockApiService {
    @GET("users/{id}")
    suspend fun getUser(
        @Path("id") userId: Int,
        @Header("X-Mock-Scenario") scenario: String? = null
    ): Response<MockUserDto>

    @GET("users")
    suspend fun listUsers(
        @Query("page") page: Int = 1,
        @Header("X-Mock-Scenario") scenario: String? = null
    ): Response<List<MockUserDto>>

    @POST("orders")
    suspend fun createOrder(
        @Body body: CreateOrderRequest,
        @Header("X-Mock-Scenario") scenario: String? = null
    ): Response<CreateOrderResponse>
}
