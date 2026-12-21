<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="2.0">
    <xsl:template match="/">
        <html>
            <head><title>Opérations de crédit</title></head>
            <body>
                <h2>Opérations de crédit</h2>
                <p>RIB : <xsl:value-of select="releve/@RIB"/></p>
                <p>Date du relevé : <xsl:value-of select="releve/dateReleve"/></p>
                <table border="1" width="90%">
                    <tr><th>Type</th><th>Date</th><th>Montant</th><th>Description</th></tr>
                    <xsl:for-each select="releve/operations/operation[@type='CREDIT']">
                        <tr>
                            <td><xsl:value-of select="@type"/></td>
                            <td><xsl:value-of select="@date"/></td>
                            <td><xsl:value-of select="@montant"/></td>
                            <td><xsl:value-of select="@description"/></td>
                        </tr>
                    </xsl:for-each>
                </table>
                <p>Total crédit : <xsl:value-of select="sum(//operation[@type='CREDIT']/@montant)"/></p>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>