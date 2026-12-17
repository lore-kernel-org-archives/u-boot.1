Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A8C5606A323
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=K0j7Dxfr;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ZvViEXC4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 54373410B4;
	Thu, 17 Dec 2026 13:15:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F4upVZzLgyyt; Thu, 17 Dec 2026 13:15:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F37474107A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797513348;
	b=d/JfdrYnqn3fyS9dzScFXhTrI2CUrtX6HklVFKbIr+0ReRxiDWT99oTa6XRx44juCTBo
	 hkTNo8qZ1Ojk/gi+9ycGhmFTFzWctKrnSTSIa526RojlZzT/q7nJJ3x7CtUyhmRS1mP8G
	 isVeYvMEhVkXabpbcOS/mGCLjLdllShAKzAYUe8InZX/Ji4P454++ySMG80VpxL3/hLDt
	 USx0lqe2Aw/3o13zsATTOYIfUGxMTsSTHFMxQ3XV+DuoC8Gd/NqbnJ2T3D0A2LZAEwKqi
	 EHoEWuMCf8gjWweeZfcDZPpY7b8qklNLOPbvWX0UO8v8mupEUl1k8y8Lvt92RyOFELg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797513348;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ga/skTrx3kZ5ariC3Umbn4YdtqTxFqeNVufXPOzDwOQ=;
	b=Gv6Xp6XR2weQA/Qcy8cNSl+fpNgNQIkmb2nSLp70T1K5K5julv0BwfZineCeNa0HuiEN
	 rSnPfKYLOsJTZjZKfne5DIh/c2XhOV50t18t0zmJdH/fla4fceVvjZxw1tJct7p6Fj6Tj
	 ssVQjPmc/8jJ5akZRVwlVgGxCj6mirL4+cOoP2xvnyr0fwIRKj6GzGfjXyMcAxXLHPSme
	 QRMdq/XwwWq8P0hqFx0CtbV4FWbcw3WjXjzxW3gCtLGRKqPcR0mDCXI8mmFNDvHAdBv4q
	 p3aefp1u2l93LgCLC2SY2MATZWkMjHe+iZLzdKNZY1I8G7tw0pIU25tf/DaASjabAfw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ZvViEXC4;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797513348;
	bh=ga/skTrx3kZ5ariC3Umbn4YdtqTxFqeNVufXPOzDwOQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=K0j7DxfrGG9SAeVNmjNMSRHqqdlW/ZyEqUigU1rJSIhblyjNjnVLf6lOhAj0IQd3Q
	 XaPiCIWh7dGbnYnlcGIVcV0k/sQaa8Bz9fQUNf8bjj9oDt0kLoyAkO6vhSbYJRajRW
	 EY7IMb7IN5C8bj0FSkUiTvH2ZU2866Nc0n3kCi9FOzrB9+aUhdWt/ybzTjX/ILBwpM
	 uiDODaYVwjd2U+QTxy/Gr15JsCZ6Kbjo6vTqp/RC0fmrIQLyjHSsIoLtKFMU/Egbdq
	 QM/JZlhoIjzD/J6Qq2yI4zBY47VCh7IMDl14g1O/hFahvbtGW6jNvPyjvHN8WimRlt
	 rC5HDc34btS/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F37474107A;
	Thu, 17 Dec 2026 13:15:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A13CD1836
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:15:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 87C0541052
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:15:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XN6lOr2yjW9E for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 13:15:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CC0CA41056
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.bonnefille@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=ZvViEXC4
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CC0CA41056
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:15:39 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 3FDAC1A1AEC;
 Thu, 17 Dec 2026 13:15:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 15F22604ED;
 Thu, 17 Dec 2026 13:15:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 60EAA103C104C; Thu, 17 Dec 2026 14:15:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797513337; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=ga/skTrx3kZ5ariC3Umbn4YdtqTxFqeNVufXPOzDwOQ=;
 b=ZvViEXC4YIV1LBBF0W2LEQxuDi0RjvtbA42YmENB3UKNqY2iWoaEUq0AY68PunUjQ8LgjL
 c0Sy87bF4ysnMkD2mbOpsaQ5Mzbr8GEbKWCZEZqaC2Y+BAn4Cg7pdv5cu2Nu414bNin2PU
 V6LLJp1qwc/SJpOYiOXTZFTXRbWHxB5pCKWprrHHYArKHsjerlVf7bg6+57eIj+/s7s03J
 /3nInt851npF40nY2qbKAD7Q+93rzvrZxUbAun6kG0JqZbrkvBJmUwmW0yTqErm7VBc93m
 OtWT4L1vQXS5rnYSulwhhLgf1Iy+ctJZINGfLsc2mOgw4fb9WjWx5C1wHbCrGg==
From: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
Date: Thu, 17 Dec 2026 14:15:15 +0100
Subject: [PATCH v2 3/4] binman: etype: xilinx-bootgen: add Zynq-7000
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-zynq7000-signature-v2-3-1a6a1e1db0fc@bootlin.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8325;
 i=thomas.bonnefille@bootlin.com; h=from:subject:message-id;
 bh=9/NkcKANLkpP2EZis9GQI/dV0r/WTSPgspELX6iT5KI=;
 b=owGbwMvMwCV2Z+MHT+XNR6wYT6slMWQrP8hV5n/+Xff/7zzuyKZZt0pOnY433mPWcZQrceYni
 /DVTmxbOkpZGMS4GGTFFFku+KeWCCw+YZySHjYRZg4rE8gQBi5OAZhI4EaGf3qHExdluqzboZrg
 fZnz5bJd/zjzls45fuPzxj0SB9ff0ilkZPj86xHnBsHn4oYRDqpqb/a/yat7vvlXo3XBRZO3Ok6
 ms9kB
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add an 'arch' property selecting the SoC architecture, defaulting to
'zynqmp' to preserve the existing behaviour.

For 'zynq' the ZynqMP-only options (auth-params, fsbl-config, keysrc-enc
and pmufw-filename) are rejected, and the PMU firmware is not required,
matching what bootgen accepts for the Zynq architecture.
Add the 32-bit ARM objcopy flags used to wrap the SPL into an ELF for bootgen.

Signed-off-by: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
---
 tools/binman/etype/xilinx_bootgen.py | 78 ++++++++++++++++++++++++++++++------
 1 file changed, 65 insertions(+), 13 deletions(-)

diff --git a/tools/binman/etype/xilinx_bootgen.py b/tools/binman/etype/xilinx_bootgen.py
index 3fe1eeea5d6..37cc3617278 100644
--- a/tools/binman/etype/xilinx_bootgen.py
+++ b/tools/binman/etype/xilinx_bootgen.py
@@ -19,19 +19,23 @@ from u_boot_pylib import command
 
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
+        - pmufw-filename: (ZynqMP only, required) Filename of PMU firmware
         - psk-key-name-hint: Name of primary secret key to use for signing the
                              secondardy public key. Format: .pem file
         - ssk-key-name-hint: Name of secondardy secret key to use for signing
                              the boot image. Format: .pem file
 
-    The etype is used to create a boot image for Xilinx ZynqMP
+    The etype is used to create a boot image for Xilinx Zynq and ZynqMP
     devices.
 
     Information for signed images:
@@ -86,11 +90,33 @@ class Entry_xilinx_bootgen(Entry_section):
             ...
         };
 
+    For Zynq-7000, select the architecture explicitly and omit the pmufw
+    firmware and the ZynqMP-only options (auth-params, fsbl-config, keysrc-enc
+    and pmufw-filename). These are rejected when arch is 'zynq':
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
@@ -101,13 +127,11 @@ class Entry_xilinx_bootgen(Entry_section):
         self._ssk_key_name_hint = None
         self.align_default = None
         self.bootgen = None
-        self.required_props = ['pmufw-filename',
-                               'psk-key-name-hint',
-                               'ssk-key-name-hint']
 
     def ReadNode(self):
         """Read properties from the xilinx-bootgen node"""
         super().ReadNode()
+        self._arch = fdt_util.GetString(self._node, 'arch', 'zynqmp')
         self._auth_params = fdt_util.GetStringList(self._node,
                                                    'auth-params')
         self._filename = fdt_util.GetString(self._node, 'filename')
@@ -120,6 +144,29 @@ class Entry_xilinx_bootgen(Entry_section):
                                                      'psk-key-name-hint')
         self._ssk_key_name_hint = fdt_util.GetString(self._node,
                                                    'ssk-key-name-hint')
+
+        if self._arch not in ('zynq', 'zynqmp'):
+            self.Raise(f"Unknown arch '{self._arch}', expected 'zynq' or 'zynqmp'")
+        if self._arch == 'zynq':
+            invalid = [prop for prop in ('auth-params', 'fsbl-config',
+                                         'keysrc-enc', 'pmufw-filename')
+                       if prop in self._node.props]
+            if invalid:
+                self.Raise(
+                    f"Properties {', '.join(invalid)} are only valid for "
+                    f"arch 'zynqmp', not '{self._arch}'")
+            self.required_props = ['psk-key-name-hint',
+                                   'ssk-key-name-hint']
+        else:
+            self.required_props = ['pmufw-filename',
+                                   'psk-key-name-hint',
+                                   'ssk-key-name-hint']
+
+        # The base class checks required_props in its ReadNode(), which runs
+        # before the arch-specific list above is known. Check them again now
+        # that they have been set.
+        self.ensure_props()
+
         self.ReadEntries()
 
     @classmethod
@@ -133,6 +180,8 @@ class Entry_xilinx_bootgen(Entry_section):
         """
         platform_elfflags = {"aarch64":
                         ["-B", "aarch64", "-O", "elf64-littleaarch64"],
+                        "arm":
+                        ["-B", "arm", "-O", "elf32-littlearm"],
                         # amd64 support makes no sense for the target
                         # platform, but we include it here to enable
                         # testing on hosts
@@ -179,7 +228,7 @@ class Entry_xilinx_bootgen(Entry_section):
                 command.run(ld, *args)
 
     def BuildSectionData(self, required):
-        """Pack node content, and create bootable, signed ZynqMP boot image
+        """Pack node content, and create bootable, signed Zynq and ZynqMP boot image
 
         The method collects the content of this node (usually SPL + dtb) and
         converts them to an ELF file. The ELF file is passed to the
@@ -187,14 +236,17 @@ class Entry_xilinx_bootgen(Entry_section):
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
+        pmufw_elf_fname = tools.get_input_filename(self._pmufw_filename) if self._arch == 'zynqmp' else None
         psk_fname = tools.get_input_filename(self._psk_key_name_hint + ".pem")
         ssk_fname = tools.get_input_filename(self._ssk_key_name_hint + ".pem")
         fsbl_config = ";".join(self._fsbl_config) if self._fsbl_config else None
@@ -207,7 +259,7 @@ class Entry_xilinx_bootgen(Entry_section):
         self._ToElf(bytearray(data), spl_elf_fname)
 
         # Call Bootgen in order to sign the SPL
-        if self.bootgen.sign('zynqmp', spl_elf_fname, pmufw_elf_fname,
+        if self.bootgen.sign(self._arch, spl_elf_fname, pmufw_elf_fname,
                         psk_fname, ssk_fname, fsbl_config,
                         auth_params, self._keysrc_enc, bootbin_fname) is None:
             # Bintool is missing; just use empty data as the output

-- 
2.56.1

