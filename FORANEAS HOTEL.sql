--CREACION DE LLAVES FK
------LLAVES FORANEAS DE TABLA RESERVACIONES--------------------
ALTER TABLE [dbo].[RESERVACIONES]  WITH CHECK ADD  CONSTRAINT [FK_COD_HOTEL] FOREIGN KEY([COD_HOTEL])
REFERENCES [dbo].[HOTEL] ([COD_HOTEL])
GO
ALTER TABLE [dbo].[RESERVACIONES] CHECK CONSTRAINT [FK_COD_HOTEL]
GO

ALTER TABLE [dbo].[RESERVACIONES]  WITH CHECK ADD  CONSTRAINT [FK_COD_CLIENTE] FOREIGN KEY([COD_CLIENTE])
REFERENCES [dbo].[CLIENTE] ([COD_CLIENTE])
GO
ALTER TABLE [dbo].[RESERVACIONES] CHECK CONSTRAINT [FK_COD_CLIENTE]
GO

ALTER TABLE [dbo].[RESERVACIONES]  WITH CHECK ADD  CONSTRAINT [FK_ID_EMPLEADO] FOREIGN KEY([ID_EMPLEADO])
REFERENCES [dbo].[EMPLEADOS] ([ID_PERSONA])
GO
ALTER TABLE [dbo].[RESERVACIONES] CHECK CONSTRAINT [FK_ID_EMPLEADO]
GO
ALTER TABLE [dbo].[RESERVACIONES]  WITH CHECK ADD  CONSTRAINT [FK_ID_HABITACION] FOREIGN KEY([ID_HABITACION])
REFERENCES [dbo].[HABITACION] ([ID_HABITACION])
GO
ALTER TABLE [dbo].[RESERVACIONES] CHECK CONSTRAINT [FK_ID_HABITACION]
GO
----------------------LLAVES FORANEAS DE LA TABLA PRODUCTOS--------------------------------------------------------------------------------------------------------------------------------------------
ALTER TABLE [dbo].[PRODUCTOS]  WITH CHECK ADD  CONSTRAINT [FK_COD_PROVEEDOR] FOREIGN KEY([COD_PROVEEDOR])
REFERENCES [dbo].[PROVEEDORES] ([COD_PROVEEDOR])
GO
ALTER TABLE [dbo].[PRODUCTOS] CHECK CONSTRAINT [FK_COD_PROVEEDOR]
GO
----------------------------------LLAVES FORANEAS DE LA TABLA EMPLEADOS------------------------------------------------------------------------------------------------------------------------------------
ALTER TABLE [dbo].[EMPLEADOS]  WITH CHECK ADD  CONSTRAINT [FK_ID_DEPARTAMENTO] FOREIGN KEY([ID_DEPARTAMENTO])
REFERENCES [dbo].[DEPARTAMENTO] ([ID_DEPARTAMENTO])
GO
ALTER TABLE [dbo].[EMPLEADOS] CHECK CONSTRAINT [FK_ID_DEPARTAMENTO]
GO
--------------------------------LLAVES FORANEAS DE LA TABLA CLIENTES--------------------------------------------------------------------------------------------------------------------------------------------
ALTER TABLE [dbo].[CLIENTE]  WITH CHECK ADD  CONSTRAINT [FK_ID_TIPO_CLIENTE] FOREIGN KEY([ID_TIPO_CLIENTE])
REFERENCES [dbo].[TIPOS_CLIENTES] ([ID_TIPO_CLIENTE])
GO
ALTER TABLE [dbo].[CLIENTE] CHECK CONSTRAINT [FK_ID_TIPO_CLIENTE]
GO
---------------------------------LLAVES FORANEAS DE LA TABLA VENTA_HABITACION ---------------------------------------------------------------------------------------------------------------------
ALTER TABLE [dbo].[VENTA_HABITACION]  WITH CHECK ADD  CONSTRAINT [FK_ID_RESERVA] FOREIGN KEY([ID_RESERVA])
REFERENCES [dbo].[RESERVACIONES] ([ID_RESERVA])
GO
ALTER TABLE [dbo].[VENTA_HABITACION] CHECK CONSTRAINT [FK_ID_RESERVA]
GO
----------------------------------LLAVES FORANEAS DE LA TABLA USUARIOS ------------------------------------------------------------------------------------------------------------------------------------------
ALTER TABLE [dbo].[USUARIOS]  WITH CHECK ADD  CONSTRAINT [FK_ROLES] FOREIGN KEY([ROLES])
REFERENCES [dbo].[ROLES] ([ID_ROLES])
GO
ALTER TABLE [dbo].[USUARIOS] CHECK CONSTRAINT [FK_ROLES]
GO
---------------------------------LLAVES FORANEAS DE LA TABLA PERMISOS-----------------------------------------------------------------------------------------------------------------------------------------------------------
ALTER TABLE [dbo].[PERMISOS]  WITH CHECK ADD  CONSTRAINT [FK_USER_NOM] FOREIGN KEY([USER_NOM])
REFERENCES [dbo].[USUARIOS] ([USER_NOM])
GO
ALTER TABLE [dbo].[PERMISOS] CHECK CONSTRAINT [FK_USER_NOM]
GO
ALTER TABLE [dbo].[PERMISOS]  WITH CHECK ADD  CONSTRAINT [FK_ID_ROL] FOREIGN KEY([ID_ROL])
REFERENCES [dbo].[ROLES] ([ID_ROLES])
GO
ALTER TABLE [dbo].[PERMISOS] CHECK CONSTRAINT [FK_ID_ROL]
GO
---------------------------------LLAVES FORANEAS DE LA TABLA PERSONA_TELEFONO------------------------------------------------------------------------------------------------------------------------------------------------------------
ALTER TABLE [dbo].[PERSONA_TELEFONO]  WITH CHECK ADD  CONSTRAINT [FK_TIPO_TELEFONO] FOREIGN KEY([TIPO_TELEFONO])
REFERENCES [dbo].[TIPO_TELEFONO] ([ID_TIPO_TELEFONO])
GO
ALTER TABLE [dbo].[PERSONA_TELEFONO] CHECK CONSTRAINT [FK_TIPO_TELEFONO]
GO
--------------------------------LLAVES FORANEAS DE LA TABLA PROVEEDOR_TELEFONO--------------------------------------------------------------------------------------------------------------------------------------------------------------------
ALTER TABLE [dbo].[PROVEEDOR_TELEFONO]  WITH CHECK ADD  CONSTRAINT [FK_TIPO_TELEFONOS] FOREIGN KEY([TIPO_TELEFONO])
REFERENCES [dbo].[TIPO_TELEFONO] ([ID_TIPO_TELEFONO])
GO
ALTER TABLE [dbo].[PROVEEDOR_TELEFONO] CHECK CONSTRAINT [FK_TIPO_TELEFONOS]
GO
--------------------------------LLAVES FORANEAS DE LA TABLA VENTA_PRODUCTO------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
ALTER TABLE [dbo].[VENTA_PRODUCTO]  WITH CHECK ADD  CONSTRAINT [FK_ID_PRODUCTO] FOREIGN KEY([ID_PRODUCTO])
REFERENCES [dbo].[PRODUCTOS] ([ID_PRODUCTOS])
GO
ALTER TABLE [dbo].[VENTA_PRODUCTO] CHECK CONSTRAINT [FK_ID_PRODUCTO]
GO