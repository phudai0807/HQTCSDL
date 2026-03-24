const API_URL = 'http://localhost:8081/api/sql/execute';

const executeBtn = document.getElementById('executeBtn');
const resetBtn = document.getElementById('resetBtn');
const sqlInput = document.getElementById('sqlInput');
const resultHead = document.getElementById('resultHead');
const resultBody = document.getElementById('resultBody');
const loadingDiv = document.getElementById('loading');
const tableContainer = document.getElementById('tableContainer');

executeBtn.addEventListener('click', async function() {
    const query = sqlInput.value.trim();

    if (!query) {
        displayMessage('⚠️ Vui lòng nhập câu lệnh SQL trước khi thực thi!', 'warning');
        return;
    }

    executeBtn.disabled = true;
    tableContainer.style.display = 'none';
    loadingDiv.style.display = 'block';

    try {
        const response = await fetch(API_URL, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({ query: query })
        });

        const responseData = await response.json();

        // Kiểm tra lỗi HTTP (400, 500...)
        if (!response.ok) {
            throw new Error(responseData.message || responseData.error || 'Lỗi thực thi từ SQL Server');
        }

        // Kiểm tra lỗi từ Backend trả về (ví dụ lỗi sai cú pháp SQL)
        if (responseData.success === false) {
             throw new Error(responseData.message || 'Lỗi truy vấn SQL');
        }

        // XỬ LÝ KẾT QUẢ HIỂN THỊ
        let dataList = responseData.data;

        // Nếu có dữ liệu trả về -> Vẽ bảng (Dành cho SELECT)
        if (dataList && Array.isArray(dataList) && dataList.length > 0) {
            buildDynamicTable(dataList);
        } 
        // Nếu không có dữ liệu bảng -> Hiển thị thông báo (Dành cho UPDATE/INSERT/DELETE)
        else {
            displayMessage('✅ ' + (responseData.message || 'Thực thi thành công, không có dữ liệu trả về.'), 'success');
        }

    } catch (error) {
        displayMessage(`❌ THẤT BẠI: ${error.message}`, 'error');
    } finally {
        loadingDiv.style.display = 'none';
        tableContainer.style.display = 'block';
        executeBtn.disabled = false;
    }
});

resetBtn.addEventListener('click', function() {
    sqlInput.value = '';
    displayMessage('Chưa có dữ liệu. Hãy nhập lệnh SQL và nhấn Thực thi.', 'neutral');
    sqlInput.focus();
});

// Hàm hỗ trợ hiển thị thông báo thay vì vẽ bảng
function displayMessage(message, type) {
    resultHead.innerHTML = '';
    
    let bgColor = 'transparent';
    let textColor = '#888'; // neutral

    if (type === 'error') {
        bgColor = '#fee2e2'; // đỏ nhạt
        textColor = '#d32f2f'; // đỏ đậm
    } else if (type === 'success') {
        bgColor = '#e8f5e9'; // xanh lá nhạt
        textColor = '#2e7d32'; // xanh lá đậm
    } else if (type === 'warning') {
        bgColor = '#fff3e0'; // cam nhạt
        textColor = '#e65100'; // cam đậm
    }

    resultBody.innerHTML = `
        <tr>
            <td style="text-align: center; color: ${textColor}; padding: 20px; font-weight: bold; background-color: ${bgColor}; border-radius: 4px;">
                ${message}
            </td>
        </tr>
    `;
}

// Hàm vẽ bảng động (Giữ nguyên logic của bạn)
function buildDynamicTable(data) {
    resultHead.innerHTML = '';
    resultBody.innerHTML = '';

    const columns = Object.keys(data[0]);

    const trHead = document.createElement('tr');
    columns.forEach(col => {
        const th = document.createElement('th');
        th.textContent = col;
        trHead.appendChild(th);
    });
    resultHead.appendChild(trHead);

    data.forEach(row => {
        const tr = document.createElement('tr');
        columns.forEach(col => {
            const td = document.createElement('td');
            let cellValue = row[col];

            if (cellValue === null || cellValue === undefined) {
                cellValue = '<span style="color: #999; font-style: italic;">N/A</span>';
            }

            td.innerHTML = cellValue;

            if (col.toLowerCase().includes('trạng thái') || col.toLowerCase().includes('status')) {
                if(cellValue === 'Up') td.classList.add('status-up');
                if(cellValue === 'Down') td.classList.add('status-down');
            }

            tr.appendChild(td);
        });
        resultBody.appendChild(tr);
    });
}