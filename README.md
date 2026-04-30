# PGLab4 — Product Accounting System (MS RPC)

A console client-server application demonstrating Remote Procedure Calls (MS RPC) on Windows.

## What it does

The **server** maintains an in-memory list of products (name, price, quantity) and exposes three RPC functions:

| Function | Description |
|---|---|
| `AddProduct(name, price, count)` | Adds a new product or updates an existing one |
| `GetPrice(name)` | Returns the price of a product, or `-1` if not found |
| `GetCount(name)` | Returns the quantity of a product, or `-1` if not found |

The **client** connects to the server over TCP and provides an interactive menu to call these functions.

## Protocol

- Transport: `ncacn_ip_tcp`, port `4567`
- Interface defined in `products.idl` (MIDL-compiled)

## Projects

| Project | Role |
|---|---|
| `PGLab4` | RPC Server |
| `PGLab4Client` | RPC Client |

## How to run

1. Build the solution in Visual Studio (`Ctrl+Shift+B`)
2. Start `PGLab4.exe` (server)
3. Start `PGLab4Client.exe [host]` (client, default host: `localhost`)
4. Use the menu in the client to add products and query their price/count
5. Press **Enter** in the server window to stop it
