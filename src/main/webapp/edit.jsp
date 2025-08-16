<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Edit Employee</title>
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet">
</head>
<body class="bg-gray-100 font-sans">
<div class="container mx-auto p-6">
    <h2 class="text-2xl font-bold text-gray-800 mb-6">Edit Employee</h2>
    <form action="employeeList" method="post" class="bg-white p-6 rounded-lg shadow-md max-w-lg mx-auto">
        <input type="hidden" name="action" value="update">
        <input type="hidden" name="employeeId" value="${employee.employeeId}">
        <div class="mb-4">
            <label class="block text-gray-700 text-sm font-bold mb-2" for="employeeName">Name</label>
            <input type="text" name="employeeName" id="employeeName" value="${employee.employeeName}" required
                   class="w-full p-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
        </div>
        <div class="mb-4">
            <label class="block text-gray-700 text-sm font-bold mb-2" for="birthday">Birthday</label>
            <input type="text" name="birthday" id="birthday" value="${employee.birthday}" placeholder="YYYY-MM-DD" required
                   class="w-full p-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
        </div>
        <div class="mb-4">
            <label class="block text-gray-700 text-sm font-bold mb-2" for="phoneNumber">Phone</label>
            <input type="text" name="phoneNumber" id="phoneNumber" value="${employee.phoneNumber}" required
                   class="w-full p-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
        </div>
        <div class="mb-4">
            <label class="block text-gray-700 text-sm font-bold mb-2" for="email">Email</label>
            <input type="email" name="email" id="email" value="${employee.email}" required
                   class="w-full p-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
        </div>
        <div class="flex justify-between">
            <button type="submit" class="bg-blue-500 text-white px-4 py-2 rounded-lg hover:bg-blue-600">
                <i class="fas fa-save mr-2"></i>Update Employee
            </button>
            <a href="employeeList" class="bg-gray-500 text-white px-4 py-2 rounded-lg hover:bg-gray-600">
                <i class="fas fa-arrow-left mr-2"></i>Back to List
            </a>
        </div>
    </form>
</div>
</body>
</html>