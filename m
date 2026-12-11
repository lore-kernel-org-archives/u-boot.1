Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D7F9606A680
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 15:52:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wKdtCGI/;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=youTnlGW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D265E81216;
	Fri, 11 Dec 2026 15:52:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wBjOj3PycaNn; Fri, 11 Dec 2026 15:52:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B40AD811EA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797004332;
	b=h/xQdPWEmbY6/FQmo0hEzBDaqyP3aY/FXyxZaLPRyNUmd7R/uVb7aUaXEBTNuke1PYvN
	 +Xn2tTk/gYY8JJefVsCFbc25T/dhOQdVmFwwNY3JHnlwWB2Su+QkF4wqdX/FSQxqwhmTl
	 wzNq+wK57o3OmrRD2Rs5f/4KanZ6N8HACfmTZjW4us8zAbU51jWezBsGULiKOm2v4gbAt
	 wHgffhMvAplWTLISFr27nLdhXy/xYcBOUBhf4CKXh4Q+iSo5baK5j5iBYQkQJpLoiQ0tF
	 4/bE9GY5oJvFYi5xgZv2u+cKVScyQ3Gubr556UDzB0wPLbSnpNcakgbPO7T4X4/OwGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797004332;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=j1/OW2ESMKPS/UcgVqpd1KK03J+sNPozgdMTxHf9WpM=;
	b=Y7kipIWMYaUE/xVpbllwfNh0doTGCLDsnFHd8p1S0XtEjUWgIp7HhZY7aKJuYARfYqa8
	 bkFgVJGxcMHmZAREXeItCe0PRunv9sxiiwvOjLGlSW7WGc0Ce59v65oV6eKHPK+VXRia1
	 lhHyHO5shZqVRDlBfQCzsoyysq3FNhQH5TZw0QiYKsoCQN8QpV5QnHSsOLE8pWNT+yxtc
	 44xJodmydihq1S6P2tr6NfEy+IKuNHB1W3Bp378cNOWuai4qFKYyGCHPWp6uxVttcwhCp
	 lhsigwjn6pa8Pj9otP19PnfWigd16ClGdX9+zEadmWayg93OvgmwtCZiooBtVmXR3xw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797004332;
	bh=j1/OW2ESMKPS/UcgVqpd1KK03J+sNPozgdMTxHf9WpM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wKdtCGI/IOuGK9mfTzESB22YBeXOA6olWY/py5ftXcbQ8a8asZDtxseyagBV9qtSE
	 eXa3a1DoHlFIDn9+Lv1J1+/fUpjSsJGYtkg9okrrCEQZJDRhBmr4/LJcan9NUb2HKd
	 t6WDfyiFlgsccVDfL9dWL6Fusg2Z8eYG1RuE1V9eY2q3OH/qry4M1an5tMVmLK7wle
	 vEEqXLphGo8RA3ftaPH6Bu5vQYNMjy0df0OHMkqS+D1L4QZW8yT1XemSFD7ePE1nx0
	 WEGwTXm43owE/35DMcPPaLOYz5wpgtPWcX0qCdUqjYmHpzKbsajAlemMkCtqeJSxVH
	 oSQAxR/RGt3ug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B40AD811EA;
	Fri, 11 Dec 2026 15:52:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C60682FF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 15:52:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AC621406C2
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 15:52:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c2px7iCHPC5D for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 15:52:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4765B406C6
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.bonnefille@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=youTnlGW
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4765B406C6
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 15:52:04 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 22D124E41971;
 Fri, 11 Dec 2026 15:52:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id ECB1060223;
 Fri, 11 Dec 2026 15:52:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 849FB11ED0BE8; Fri, 11 Dec 2026 16:52:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797004322; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=j1/OW2ESMKPS/UcgVqpd1KK03J+sNPozgdMTxHf9WpM=;
 b=youTnlGWxPCapcbS/wOe4jSN/nPNUMlZei7znZ0yzoMzJt3/1mmPiY/nsYqFkiXLkDBpoT
 iIpX3FixZHyi/ImaRhUrGBkcPJF99soDPTk0o+60alhyykaRrH9xo1eGtuZ+thItL0UTYg
 FbL7GRAZnpb6PQhZDAYlocDKjyjO7abQhnuw6ba2CnzJp2gPlrQF14/20MyGkKktMvN9nS
 rGE3RG44pr6CijmhiuVE5OOGjkDSKdBd0bXcGgZaN/4gMunIpeT3mMAMA9iNlDq6B12f9A
 v3HintvzlIjO6yC3gR0uyRXvaNTZxngOD85CHAlcBEtfLmMkRIt9jFKdJgqFOQ==
From: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
Date: Fri, 11 Dec 2026 16:51:55 +0100
Subject: [PATCH 3/3] binman: etype: xilinx-bootgen: add Zynq-7000 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-zynq7000-signature-v1-3-bc41c11c41fa@bootlin.com>
References: <20261211-zynq7000-signature-v1-0-bc41c11c41fa@bootlin.com>
In-Reply-To: <20261211-zynq7000-signature-v1-0-bc41c11c41fa@bootlin.com>
To: u-boot@lists.u-boot-project.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Miqu=C3=A8l_Raynal?= <miquel.raynal@bootlin.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, Tom Rini <trini@konsulko.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Thomas Bonnefille <thomas.bonnefille@bootlin.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=7401;
 i=thomas.bonnefille@bootlin.com; h=from:subject:message-id;
 bh=4nqNcKazB1mwiZpplkEWEa27J/Xc/4wW8Gg/vOtNRrY=;
 b=owGbwMvMwCV2Z+MHT+XNR6wYT6slMWTLyEjbWzhKzu34+M7lyFGu33fX7PUJ7JRf/EHPPcVk3
 n67KzKWHaUsDGJcDLJiiiwX/FNLBBafME5JD5sIM4eVCWQIAxenAEykeSojw9Fv+u+3zU/vUNj5
 bOEvfg3v4IwzuWarrv6v7J3E535z7XaGf/quGhuUVR9a6czxf5PU78e5qc7vXQ4bT6Zle6h74/4
 5nAA=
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

Add an 'arch' property selecting the SoC architecture, defaulting to
'zynqmp' to preserve the existing behaviour.

For 'zynq' the PMU firmware is not required and the ZynqMP-only options
(auth-params, fsbl-config, keysrc-enc and pmufw-filename) are ignored,
matching what bootgen accepts for the Zynq architecture. Add the 32-bit
ARM objcopy flags used to wrap the SPL into an ELF for bootgen.

Signed-off-by: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
---
 tools/binman/etype/xilinx_bootgen.py | 62 +++++++++++++++++++++++++++++-------
 1 file changed, 50 insertions(+), 12 deletions(-)

diff --git a/tools/binman/etype/xilinx_bootgen.py b/tools/binman/etype/xilinx_bootgen.py
index 3fe1eeea5d6..172783b5140 100644
--- a/tools/binman/etype/xilinx_bootgen.py
+++ b/tools/binman/etype/xilinx_bootgen.py
@@ -19,19 +19,24 @@ from u_boot_pylib import command
 
 # pylint: disable=C0103
 class Entry_xilinx_bootgen(Entry_section):
-    """Signed SPL boot image for Xilinx ZynqMP devices
+    """Signed SPL boot image for Xilinx Zynq and ZynqMP devices
 
     Properties / Entry arguments:
-        - auth-params: (Optional) Authentication parameters passed to bootgen
-        - fsbl-config: (Optional) FSBL parameters passed to bootgen
-        - keysrc-enc: (Optional) Key source when using decryption engine
-        - pmufw-filename: Filename of PMU firmware. Default: pmu-firmware.elf
+        - arch: (Optional) Xilinx SoC architecture. Valid values are 'zynqmp'
+            (default) and 'zynq'.
+        - auth-params: (Optional, ZynqMP only) Authentication parameters passed
+            to bootgen
+        - fsbl-config: (Optional, ZynqMP only) FSBL parameters passed to bootgen
+        - keysrc-enc: (Optional, ZynqMP only) Key source when using decryption
+            engine
+        - pmufw-filename: (ZynqMP only) Filename of PMU firmware.
+            Default: pmu-firmware.elf
         - psk-key-name-hint: Name of primary secret key to use for signing the
                              secondardy public key. Format: .pem file
         - ssk-key-name-hint: Name of secondardy secret key to use for signing
                              the boot image. Format: .pem file
 
-    The etype is used to create a boot image for Xilinx ZynqMP
+    The etype is used to create a boot image for Xilinx Zynq and ZynqMP
     devices.
 
     Information for signed images:
@@ -86,11 +91,32 @@ class Entry_xilinx_bootgen(Entry_section):
             ...
         };
 
+    For Zynq-7000, select the architecture explicitly and omit the pmufw
+    firmware and the ZynqMP-only options:
+
+    Example node::
+
+        spl {
+            filename = "boot.signed.bin";
+
+            xilinx-bootgen {
+                arch = "zynq";
+                psk-key-name-hint = "psk0";
+                ssk-key-name-hint = "ssk0";
+
+                u-boot-spl-nodtb {
+                };
+                u-boot-spl-dtb {
+                };
+            };
+        };
+
     [1] https://docs.xilinx.com/r/en-US/ug1283-bootgen-user-guide/Using-Authentication
 
     """
     def __init__(self, section, etype, node):
         super().__init__(section, etype, node)
+        self._arch = None
         self._auth_params = None
         self._entries = OrderedDict()
         self._filename = None
@@ -101,13 +127,13 @@ class Entry_xilinx_bootgen(Entry_section):
         self._ssk_key_name_hint = None
         self.align_default = None
         self.bootgen = None
-        self.required_props = ['pmufw-filename',
-                               'psk-key-name-hint',
+        self.required_props = ['psk-key-name-hint',
                                'ssk-key-name-hint']
 
     def ReadNode(self):
         """Read properties from the xilinx-bootgen node"""
         super().ReadNode()
+        self._arch = fdt_util.GetString(self._node, 'arch', 'zynqmp')
         self._auth_params = fdt_util.GetStringList(self._node,
                                                    'auth-params')
         self._filename = fdt_util.GetString(self._node, 'filename')
@@ -120,6 +146,10 @@ class Entry_xilinx_bootgen(Entry_section):
                                                      'psk-key-name-hint')
         self._ssk_key_name_hint = fdt_util.GetString(self._node,
                                                    'ssk-key-name-hint')
+
+        if self._arch not in ('zynq', 'zynqmp'):
+            self.Raise(f"Unknown arch '{self._arch}', expected 'zynq' or 'zynqmp'")
+
         self.ReadEntries()
 
     @classmethod
@@ -133,6 +163,8 @@ class Entry_xilinx_bootgen(Entry_section):
         """
         platform_elfflags = {"aarch64":
                         ["-B", "aarch64", "-O", "elf64-littleaarch64"],
+                        "arm":
+                        ["-B", "arm", "-O", "elf32-littlearm"],
                         # amd64 support makes no sense for the target
                         # platform, but we include it here to enable
                         # testing on hosts
@@ -179,7 +211,7 @@ class Entry_xilinx_bootgen(Entry_section):
                 command.run(ld, *args)
 
     def BuildSectionData(self, required):
-        """Pack node content, and create bootable, signed ZynqMP boot image
+        """Pack node content, and create bootable, signed Zynq and ZynqMP boot image
 
         The method collects the content of this node (usually SPL + dtb) and
         converts them to an ELF file. The ELF file is passed to the
@@ -187,14 +219,20 @@ class Entry_xilinx_bootgen(Entry_section):
         Platform Management Unit (PMU) firmware into a bootable image
         for ZynqMP devices. The image is signed within this step.
 
-        The result is a bootable, signed SPL image for Xilinx ZynqMP devices.
+        For Zynq-7000 (arch = "zynq") the SPL ELF file is passed to bootgen
+        as the bootloader (FSBL) partition. No PMU firmware is used.
+
+        The result is a bootable, signed SPL image for Xilinx Zynq(MP) devices.
         """
         data = super().BuildSectionData(required)
         bootbin_fname = self._filename if self._filename else \
                             tools.get_output_filename(
                             f'boot.{self.GetUniqueName()}.bin')
 
-        pmufw_elf_fname = tools.get_input_filename(self._pmufw_filename)
+        if self._arch == 'zynqmp':
+            pmufw_elf_fname = tools.get_input_filename(self._pmufw_filename)
+        else:
+            pmufw_elf_fname = None
         psk_fname = tools.get_input_filename(self._psk_key_name_hint + ".pem")
         ssk_fname = tools.get_input_filename(self._ssk_key_name_hint + ".pem")
         fsbl_config = ";".join(self._fsbl_config) if self._fsbl_config else None
@@ -207,7 +245,7 @@ class Entry_xilinx_bootgen(Entry_section):
         self._ToElf(bytearray(data), spl_elf_fname)
 
         # Call Bootgen in order to sign the SPL
-        if self.bootgen.sign('zynqmp', spl_elf_fname, pmufw_elf_fname,
+        if self.bootgen.sign(self._arch, spl_elf_fname, pmufw_elf_fname,
                         psk_fname, ssk_fname, fsbl_config,
                         auth_params, self._keysrc_enc, bootbin_fname) is None:
             # Bintool is missing; just use empty data as the output

-- 
2.56.1

