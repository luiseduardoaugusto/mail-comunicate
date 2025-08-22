<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    
    <xsl:output method="html" version="1.0" encoding="UTF-8" indent="yes"/>
    
    <!-- Plantilla principal -->
    <xsl:template match="/">
        <html>
            <head>
                <meta charset="UTF-8"/>
                <title>Carta de Bienvenida AIEP</title>
                <style>
                    body {
                        margin: 0;
                        padding: 0;
                        font-family: Arial, sans-serif;
                        background-color: #f5f5f5;
                    }
                    .page {
                        width: 612px;
                        height: 792px;
                        margin: 20px auto;
                        background-color: white;
                        box-shadow: 0 0 10px rgba(0,0,0,0.1);
                        position: relative;
                        overflow: hidden;
                    }
                    .background-image {
                        position: absolute;
                        top: 0;
                        left: 0;
                        width: 100%;
                        height: 100%;
                        z-index: 1;
                    }
                    .content {
                        position: relative;
                        z-index: 2;
                    }
                    .email-field {
                        position: absolute;
                        top: 320px;
                        left: 350px;
                        width: 200px;
                        height: 25px;
                        border: 1px solid #ccc;
                        background-color: white;
                        padding: 5px;
                        font-size: 12px;
                        z-index: 3;
                    }
                    .email-domain {
                        position: absolute;
                        top: 325px;
                        left: 555px;
                        font-size: 10px;
                        color: #000000;
                        z-index: 3;
                    }
                    .field-value {
                        color: #0066cc;
                        font-weight: bold;
                    }
                </style>
            </head>
            <body>
                <div class="page">
                    <!-- Imagen de fondo -->
                    <img src="carta-bienvenida-final.png" alt="Carta de Bienvenida AIEP" class="background-image"/>
                    
                    <!-- Contenido superpuesto -->
                    <div class="content">
                        <!-- Campo de correo del estudiante -->
                        <div class="email-field">
                            <xsl:value-of select="//field[@id='usuario_alumno']"/>
                        </div>
                        
                        <!-- Dominio del correo -->
                        <div class="email-domain">@correoaiep.cl</div>
                    </div>
                </div>
                
                <!-- Información del documento -->
                <div style="text-align: center; margin: 20px; font-size: 12px; color: #666;">
                    <p><strong>Documento generado desde XML usando XSLT</strong></p>
                    <p>Para convertir a PDF: Imprime esta página como PDF o usa herramientas como wkhtmltopdf</p>
                </div>
            </body>
        </html>
    </xsl:template>
    
    <!-- Plantilla para campos de texto -->
    <xsl:template match="text">
        <span class="text-content">
            <xsl:value-of select="."/>
        </span>
    </xsl:template>
    
    <!-- Plantilla para campos de entrada -->
    <xsl:template match="field[@id]">
        <span class="field-value">
            <xsl:value-of select="@id"/>
        </span>
    </xsl:template>
    
</xsl:stylesheet>
