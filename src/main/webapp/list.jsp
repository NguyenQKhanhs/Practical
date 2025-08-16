<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Employee List</title>
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet">
</head>
<body class="bg-gray-100 font-sans">
<div class="container mx-auto p-6">
    <h2 class="text-2xl font-bold text-gray-800 mb-6">Employee List</h2>

    <!-- Search Form -->
    <form action="employeeList" method="get" class="mb-6 flex flex-col sm:flex-row gap-4">
        <input type="text" name="search" value="${search}" placeholder="Search by name or email"
               class="w-full sm:w-64 p-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
        <button type="submit" class="bg-blue-500 text-white px-4 py-2 rounded-lg hover:bg-blue-600">
            <i class="fas fa-search mr-2"></i>Search
        </button>
    </form>

    <!-- Add Employee Button -->
    <a href="add.jsp" class="inline-block bg-green-500 text-white px-4 py-2 rounded-lg mb-6 hover:bg-green-600">
        <i class="fas fa-plus mr-2"></i>Add New Employee
    </a>

    <!-- Employee Table -->
    <div class="overflow-x-auto bg-white shadow-md rounded-lg">
        <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gray-50">
            <tr>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">ID</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Name</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Birthday</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Phone</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Email</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Actions</th>
            </tr>
            </thead>
            <tbody class="bg-white divide-y divide-gray-200">
            <c:forEach var="employee" items="${employeeList}">
                <tr class="hover:bg-gray-50">
                    <td class="px-6 py-4 whitespace-nowrap">${employee.employeeId}</td>
                    <td class="px-6 py-4 whitespace-nowrap">${employee.employeeName}</td>
                    <td class="px-6 py-4 whitespace-nowrap">${employee.birthday}</td>
                    <td class="px-6 py-4 whitespace-nowrap">${employee.phoneNumber}</td>
                    <td class="px-6 py-4 whitespace-nowrap">${employee.email}</td>
                    <td class="px-6 py-4 whitespace-nowrap">
                        <a href="employeeList?action=edit&employeeId=${employee.employeeId}"
                           class="text-blue-500 hover:text-blue-700 mr-4"><i class="fas fa-edit"></i> Edit</a>
                        <a href="employeeList?action=delete&employeeId=${employee.employeeId}"
                           onclick="return confirm('Are you sure?')"
                           class="text-red-500 hover:text-red-700"><i class="fas fa-trash-alt"></i> Delete</a>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>

    <!-- Pagination -->
    <div class="mt-6 flex justify-center">
        <div class="inline-flex rounded-md shadow-sm">
            <c:if test="${currentPage > 1}">
                <a href="employeeList?page=${currentPage - 1}&search=${search}"
                   class="px-4 py-2 bg-white border border-gray-300 rounded-l-md text-sm font-medium text-gray-700 hover:bg-gray-50">
                    <i class="fas fa-chevron-left mr-2"></i>Previous
                </a>
            </c:if>
            <c:forEach begin="1" end="${totalPages}" var="i">
                <a href="employeeList?page=${i}&search=${search}"
                   class="px-4 py-2 border border-gray-300 text-sm font-medium ${i == currentPage ? 'bg-blue-500 text-white' : 'bg-white text-gray-700 hover:bg-gray-50'}">
                        ${i}
                </a>
            </c:forEach>
            <c:if test="${currentPage < totalPages}">
                <a href="employeeList?page=${currentPage + 1}&search=${search}"
                   class="px-4 py-2 bg-white border border-gray-300 rounded-r-md text-sm font-medium text-gray-700 hover:bg-gray-50">
                    Next<i class="fas fa-chevron-right ml-2"></i>
                </a>
            </c:if>
        </div>
    </div>
</div>
</body>
</html>