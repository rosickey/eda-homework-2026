## 第四次作业（HW04）：测试一

### 1. 编写测试cd4028模块(51/52)，cd40110模块(53/54)


### 2. 设计要求

- 必须使用课堂已经订正的 clk_gen.v 模块文件进行测试。
- top_tb.v实例化cd4028或cd40110进行测试
- 注意大小写和缩进。

### 3. 提交文件和 PR

| 路径 | 说明 |
| --- | --- |
| `students/240201101/HW04/clk_gen.v` | 激励信号模块 |
| `students/240201101/HW04/cd4028.v或cd40110` | cd4028模块或cd40110模块 |
| `students/240201101/HW04/top_tb.v` | 测试程序，必须实例化测试模块|
| `students/240201101/HW04/report.png` | 波形图文件 |


在自己的学号分支上，通过 Pull Request 提交至教师仓库 `rosickey/verilog-homework-2026` 的 `main`。标题格式为：

```text
[240201101] HW04 - 王小明
```

请替换为自己的学号和姓名。Git 具体操作[四、正常提交课程作业](https://github.com/rosickey/eda-homework-2026#%E5%9B%9B%E6%AD%A3%E5%B8%B8%E6%8F%90%E4%BA%A4%E8%AF%BE%E7%A8%8B%E4%BD%9C%E4%B8%9A)