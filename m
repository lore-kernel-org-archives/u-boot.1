Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 117DD606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uLQeEIaT;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b/It43QZ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CCC2E82181;
	Thu, 17 Dec 2026 13:15:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F7XP9uYUo4OI; Thu, 17 Dec 2026 13:15:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9436D821AD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797513346;
	b=OeiMC1T7jVbQzK6Pxf2zqwuYoLDXq/5+S1knuCSgw/5Sw9G/7aqulEPQcpSwgI8BA48+
	 QJy+y7+fCqtdNVwVHoULEsCNlsHSVeODYkqCuYaB8hjyb2sQJ3cQ0hr9s8Szvfv+E1AfB
	 AWLYZCShIY/WkJHKOT+L2XYZKD1PXdzP7JcTmKMTms65mqLV2rQjixHFQVEfvw9CTfsWX
	 vEC70RC7NKtB5LXjgKwu8yzpj2S8eqhUCtk6Q8GnXCjoqDXRc0B9ZlwmmJcp/KQxI91IE
	 OazAAZkGEwtFp/nyHm6VOdcjLOSkQvBZ5iEGupI1cJqvqKtoPuQeYCBA5qNGpJNVy0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797513346;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=WTAtG0lXouaAG1f8LxSD4O8bHcX9DpALnusyMXfCdlY=;
	b=kyzjvCWFpGcaR+776bpJWc+UXVCCLw7bpS3RC93CO0ExMBp44c+a2CXkuPS0YXz4HYPY
	 Jk+XBAMu6h71IQSYTI7HGfvHXH4GXUP2cOM+j2xJO4apkmPGjGRaAXhwDTM2c694vvHPQ
	 IYH328AJFjBftf1m2fDlPPHZHlx9/uBnWFzXGaNPTwRj8dJiTEzAyhujNE6aULuUkb63e
	 tmc71Thl6muCnftOdfomdT4Tc419VNmJSEPg9LQj9Hu53409h0jrpBUwraqKHqze8jbJC
	 c4wJ0N2RtZbvB2DH+LHuaNUaIooHVRMYCM0x4GV2zwOdepFK7wutP4wW2K2XkgOFyYA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797513346;
	bh=WTAtG0lXouaAG1f8LxSD4O8bHcX9DpALnusyMXfCdlY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uLQeEIaTkZKJuYzj93esJvIJDTlPK0Wb6on4eqmb38Pg4586NPYgGTGLNefI3ckz+
	 EzobC6r9Aja04jR3lZApls6kJiEe1kasCv6NjWHfwpwW85Fc6hIP+jhFei79RpS9aB
	 cfuf1+IVpd5nriY3xD69LoJ3IF5GGEFgra5FSflRmmgjrcJcaF/sds7a1PKpUyIkba
	 fLpxezfc+Xae+Q/b4Vy64o+OW1WUe41BN5RRb/cktYsa+xYIZitK8dVB7xx1u7AeI1
	 pchDsXUsDDz8tfR3tZT7aWXtHQFcPMvz05OR/8SNF6FbKdSCHCzLJ3Z0s0PSd+68j8
	 uMDY6wZG5yBlw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9436D821AD;
	Thu, 17 Dec 2026 13:15:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5DD81E5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:15:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 439B141052
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:15:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e7l4UUeuXm2D for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 13:15:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AC86540FFF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.bonnefille@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=b/It43QZ
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AC86540FFF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:15:38 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 49F8E1A1AF6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:15:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 18B01604ED;
 Thu, 17 Dec 2026 13:15:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 53E3C103C1D1E; Thu, 17 Dec 2026 14:15:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797513336; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=WTAtG0lXouaAG1f8LxSD4O8bHcX9DpALnusyMXfCdlY=;
 b=b/It43QZvqW2CUsMHyQZPTbGyAAhu0njDFRk7r/Mdx4/NmVt6+8O13uHtoAWaPf0kab+FD
 H+9IrI2G7vEGN6eXbV+QWitDxrzbGwwjm2kEKk+mxX5yf1QOs1Lo7od9Meq7JtWG7A5Xix
 V7kKZizMhHxjlTY9sUah1wEbOOpHDTBMNGX+60DILDM2Z1FxUl4rqt8JOIfXFEzhyEHAe6
 HcQ5HbuWnuGMQFSo4STOH0pz+AGOeVPoXUI3LJ3GaiaipcCGCvUiD1zFQrqZmCUmE47lNS
 Zxjf99msBG0RykZGrNGiSij7BryVW+J6RIHGWFObTXFZIZJhlWOeWCJzDGRW+w==
From: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
Date: Thu, 17 Dec 2026 14:15:14 +0100
Subject: [PATCH v2 2/4] binman: btool: bootgen: support the zynq architecture
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-zynq7000-signature-v2-2-1a6a1e1db0fc@bootlin.com>
References: <20261217-zynq7000-signature-v2-0-1a6a1e1db0fc@bootlin.com>
In-Reply-To: <20261217-zynq7000-signature-v2-0-1a6a1e1db0fc@bootlin.com>
To: u-boot@lists.u-boot-project.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Miqu=C3=A8l_Raynal?= <miquel.raynal@bootlin.com>, 
 =?utf-8?q?K=C3=B6ry_Maicent?= <kory.maincent@bootlin.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes?= <jeremie.dautheribes@bootlin.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, Tom Rini <trini@konsulko.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Thomas Bonnefille <thomas.bonnefille@bootlin.com>, 
 Marek Vasut <marex@nabladev.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4316;
 i=thomas.bonnefille@bootlin.com; h=from:subject:message-id;
 bh=noKEnjCmYhOR9ty+UTH3knjJ8q+h2QltHM6BdJIhKsk=;
 b=owGbwMvMwCV2Z+MHT+XNR6wYT6slMWQrP8hlKNv0+PlU3tzjM7uz5j5etmny9K5njkVrX+S5l
 Ex8PaNctKOUhUGMi0FWTJHlgn9qicDiE8Yp6WETYeawMoEN4eIUgIk8+8nI0NdR8rDg2Rffku0O
 fDMWTDL8KHJL26XC4Oqt3X9fvtqeycrIsDdtlZ89k/za2xyrN3md/7Bx7oNZUbFf/k/0+pR/Nvx
 FMwcA
X-Developer-Key: i=thomas.bonnefille@bootlin.com; a=openpgp;
 fpr=D04F657410A3C83364675691DCB1F04923B3C43A
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The bootgen bintool always builds a ZynqMP BIF, hardcoding
destination_cpu=a53-0 and a [pmufw_image] partition.
Zynq-7000 SoC doesn't have a PMU nor an a53 core.

Create two different BIF files depending on the SoC (Zynq/ZynqMP).

Signed-off-by: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
---
 tools/binman/btool/bootgen.py | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/tools/binman/btool/bootgen.py b/tools/binman/btool/bootgen.py
index f740381b704..4bfb4d1f24d 100644
--- a/tools/binman/btool/bootgen.py
+++ b/tools/binman/btool/bootgen.py
@@ -48,19 +48,23 @@ class Bintoolbootgen(bintool.Bintool):
         the same: load bitstream, bootstrap u-boot.
 
         Args:
-            arch (str): Xilinx SoC architecture. Currently only 'zynqmp' is
-                supported.
+            arch (str): Xilinx SoC architecture. 'zynqmp' bundles the SPL
+                together with PMU firmware into a signed boot image. 'zynq'
+                (Zynq-7000) creates a signed FSBL/SPL boot image without any
+                PMU firmware.
             spl_elf_fname (str): Filename of SPL ELF file. The filename must end
                 with '.elf' in order for bootgen to recognized it as an ELF
                 file. Otherwise the start address field is missinterpreted.
-            pmufw_elf_fname (str): Filename PMU ELF firmware.
+            pmufw_elf_fname (str): Filename PMU ELF firmware. ZynqMP only; must
+                be None for 'zynq'.
             psk_fname (str): Filename of the primary secret key (psk). The psk
                 is a .pem file which holds the RSA private key used for signing
                 the secondary secret key.
             ssk_fname (str): Filename of the secondary secret key. The ssk
                 is a .pem file which holds the RSA private key used for signing
                 the actual boot firmware.
-            fsbl_config (str): FSBL config options. A string list of fsbl config
+            fsbl_config (str): FSBL config options. ZynqMP only; must be None
+                for 'zynq'. A string list of fsbl config
                 options. Valid values according to [2] are:
                 "bh_auth_enable": Boot Header Authentication Enable: RSA
                     authentication of the bootimage is done
@@ -72,7 +76,8 @@ class Bintoolbootgen(bintool.Bintool):
                     for more information.
                 There are more options which relate to PUF (physical unclonable
                 functions). Please refer to Xilinx manuals for further info.
-            auth_params (str): Authentication parameter. A semicolon separated
+            auth_params (str): Authentication parameter. ZynqMP only; must be
+                None for 'zynq'. A semicolon separated
                 list of authentication parameters. Valid values according to [3]
                 are:
                 "ppk_select=<0|1>" - Select which ppk to use
@@ -82,7 +87,8 @@ class Bintoolbootgen(bintool.Bintool):
                     user efuses.
                 "auth_header" - To authenticate headers when no partition
                     is authenticated.
-            keysrc_enc (str): This specifies the Key source for encryption.
+            keysrc_enc (str): Key source for encryption. ZynqMP only; must be
+                None for 'zynq'.
                 Valid values according to [3] are:
                 "bbram_red_key" - RED key stored in BBRAM
                 "efuse_red_key" - RED key stored in eFUSE
@@ -107,7 +113,15 @@ class Bintoolbootgen(bintool.Bintool):
         _auth_params = f"[auth_params] {auth_params}" if auth_params else ""
         _keysrc_enc  = f"[keysrc_encryption] {keysrc_enc}" if keysrc_enc else ""
 
-        bif_template = f"""u_boot_spl_aes_rsa: {{
+        if arch == 'zynq':
+            bif_template = f"""u_boot_spl_rsa: {{
+            [pskfile] {psk_fname}
+            [sskfile] {ssk_fname}
+            [ bootloader,
+              authentication = rsa] {spl_elf_fname}
+        }}"""
+        else:
+            bif_template = f"""u_boot_spl_aes_rsa: {{
             [pskfile] {psk_fname}
             [sskfile] {ssk_fname}
             {_keysrc_enc}

-- 
2.56.1

