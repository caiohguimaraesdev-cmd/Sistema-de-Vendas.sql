CREATE DATABASE SistemaVendas;
USE SistemaVendas;

CREATE TABLE CLIENTES (
    CodigoDoCliente VARCHAR(5) NOT NULL,
    NomeDaEmpresa VARCHAR(40) NOT NULL,
    NomeDoContato VARCHAR(30),
    CargoDoContato VARCHAR(30),
    PRIMARY KEY (CodigoDoCliente)
);

CREATE TABLE FUNCIONARIOS (
    CodigoDoFuncionario INT NOT NULL AUTO_INCREMENT,
    Sobrenome VARCHAR(20) NOT NULL,
    Nome VARCHAR(10) NOT NULL,
    Cargo VARCHAR(30),
    PRIMARY KEY (CodigoDoFuncionario)
);

CREATE TABLE PEDIDOS (
    NumeroDoPedido INT NOT NULL AUTO_INCREMENT,
    CodigoDoCliente VARCHAR(5),
    CodigoDoFuncionario INT,
    DataDoPedido DATETIME,
    PRIMARY KEY (NumeroDoPedido),
    FOREIGN KEY (CodigoDoCliente) REFERENCES CLIENTES(CodigoDoCliente),
    FOREIGN KEY (CodigoDoFuncionario) REFERENCES FUNCIONARIOS(CodigoDoFuncionario)
);