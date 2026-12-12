Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E98F606A31D
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 07:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pEuRBO1C;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4XIRLzx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1B51D40D40;
	Sat, 12 Dec 2026 07:03:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P_9dOZbRzk6M; Sat, 12 Dec 2026 07:03:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E4DCA40D46
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797058985;
	b=J0AfFgABdp0kIEqJcztpeHcwNapZje/O+SwBvfCgHXXeLLEZfC264B+gO3KFj7uBfGUO
	 cv6a+HB4GppkOi1PDaP94raHxafBg2G9pVPggAa8NU3J5WZMv/9Md2/F4RYmTmzAwE7QY
	 1kL1ZgwRaHqZbdORJyA9caSnD8ORuu7fgVmxjrMTUBhY0WUjuBCnMkzwr4VusCdBx9jPk
	 BxuiC6eZI0snQ1CxP6Ia8twWDKTKnmpyOOlzyqWqe85sS01AlzLNTy7Mn0iQL+qAyFHkv
	 5QcLAtVMKYT8TsmXw+S7zmS6XmMdqDYhF5ETEjfZQSTHiJJ59kPP/obbqgmqZOB2VSA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797058985;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=Rx2HWNs+kyAp5rws+cIErSJ1eC9pnZc2A9CNjqW3uiM=;
	b=mFJVvJOvJKceAdXuWgtNTQXL1d2w4mCwyJg/ae/Dyb9neQeAmexqQX7qFtFeGUcMJkWx
	 0LZjivLZ22rLzGa2F3x7tXxA2onNqjDFbEvuXs8Or4kh2+5Ae+j9yjGBDD1apHZS+/88/
	 JxX7BZnl2r/xmFBP3EJAbIxw6UCHNX7fCA8yF2qqkSJJ98aYZR+28B8VZ7a7cXR6EuhZe
	 GkUtu4QvgdVJq0FqHEdjGXa3XBvzl3oAMVU2B2WRGaCxddpAQfzI64L00PEwjrOJrczhF
	 o7gsvSQJE5L8YChDYdt8ttRIwuO4vf2eTdOPAJsU7lDr8SATr4AN4Fjpe0MTcK/7Bbg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797058985;
	bh=Rx2HWNs+kyAp5rws+cIErSJ1eC9pnZc2A9CNjqW3uiM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=pEuRBO1C327U+CLv/ilZ5detkZTFevoHiu7EQVhcUk3uKgrKWghq0gCGGiAYoAIC0
	 gzipbGRYHzH5shQBgNZGgMPD1kOlG1nGGqcNYhXMUAiR5otkC9T4+R5LOcEf68nVl2
	 EJIRZ6lK0XcFVjLK9RChy90PRnlCJLAamB+PZSBZY4akm79Ix0l5HcT676LFWXBCGG
	 ZXYFpsXK0Q3FGFS6j49fxMXAhzCtJqlhoUqrZZARGiFlqAS/w7RfAqMmE27jkDxaAD
	 KKMUTZqsfm16eqPca9eGNFlke4B7nVxvJfakgopdEV1l2pcUGL5ZucyYfy/7g2z7sH
	 hxhu6l3XWGT2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E4DCA40D46;
	Sat, 12 Dec 2026 07:03:04 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id CCEF1111
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BE8AF401CA
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c1Tm1DrtOR7b for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 03:35:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8503740173
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org;
 envelope-from=devnull+guptarud.gmail.com@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=k4XIRLzx
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8503740173
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 419FD6149A;
 Sat, 12 Dec 2026 03:35:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id E93551F01564;
 Sat, 12 Dec 2026 03:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797046514;
 bh=Rx2HWNs+kyAp5rws+cIErSJ1eC9pnZc2A9CNjqW3uiM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=k4XIRLzx74iegSA/4hZ6YWLAf6oZDFoJtEzgqqnz15NBvNCjtBmiXYnLc18YCQI7p
 pWhR5eAIHT4BJJRP/oqCVcS7x9mFTIwT7aXFJVxOpGHaTSPy5XkeTasWDWfkqZYqG/
 oLU9FlVBO7venQyGRosB8oWMILcXnoim8xU1wrAFTk1d29kzsRT2K8FWO2gntaFm2T
 oqcNrgvXe/wz477aasKpVVD+Xd8CTyIzI4BDaeB6R6PaNipf1DmtjtG8ajFRLep/sS
 903+vVdEQKpWunxzDqdGAk7isvmBLA5sY705kfhsHmwCKDKPJGdDOSnXPy6k5+6UOG
 BKMpF9L90FWKQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 31A8D52C46;
 Sat, 12 Dec 2026 03:35:12 +0000 (UTC)
From: Rudraksha Gupta via B4 Relay <devnull+guptarud.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 19:35:14 -0800
Subject: [PATCH 08/10] binman: Add rockchip-rkboot entry type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-ppp-v1-8-5752d3cc0ed1@gmail.com>
References: <20261211-ppp-v1-0-5752d3cc0ed1@gmail.com>
In-Reply-To: <20261211-ppp-v1-0-5752d3cc0ed1@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Quentin Schulz <u-boot@0leil.net>, 
 Tom Rini <trini@konsulko.com>, Anatolij Gustschin <ag.dev.uboot@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, Marek Vasut <marex@nabladev.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Peter Robinson <pbrobinson@gmail.com>, Rudraksha Gupta <guptarud@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797046507; l=14452;
 i=guptarud@gmail.com; s=20240916; h=from:subject:message-id;
 bh=Eiw26vOK7rWP876VBPzQfHgVcfzRcpl2AT3FehEPHSE=;
 b=D3gWJrindJQVXOCTTdcskgkX2j295es6jPHXSJ4NTWJcmzNx9Q0v01Stlp9pXKodmHF5e/DGa
 5/TMq8rndVQCh05qLU7+1jrlXB9YfY1/MTlL5J0dlQAMZarDMihqIaT
X-Developer-Key: i=guptarud@gmail.com; a=ed25519;
 pk=ETrudRugWAtOpr0OhRiheQ1lXM4Kk4KGFnBySlKDi2I=
X-Endpoint-Received: by B4 Relay for guptarud@gmail.com/20240916 with
 auth_id=211
X-Original-From: Rudraksha Gupta <guptarud@gmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Sat, 12 Dec 2026 07:02:22 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: guptarud@gmail.com
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Rudraksha Gupta <guptarud@gmail.com>

rkdeveloptool only loads loaders in Rockchip's RKBOOT format, and
building one currently needs boot_merger from rkbin.

Add a rockchip-rkboot entry type that builds it from two subnodes:

- code471: TPL (DDR init)
- code472: SPL and its FIT payload

It handles the 2 KiB alignment, the RC4 encryption that pre-RK35xx
BootROMs expect, the CRC-32 trailer, and reproducible timestamps via
SOURCE_DATE_EPOCH.

The tests cover RC4, unencrypted RK3588 images, SOURCE_DATE_EPOCH and
a missing subnode.

Signed-off-by: Rudraksha Gupta <guptarud@gmail.com>
---
 scripts/pylint.base                                |   1 +
 tools/binman/etype/rockchip_rkboot.py              | 191 +++++++++++++++++++++
 tools/binman/ftest.py                              |  65 +++++++
 tools/binman/test/vendor/rockchip_rkboot.dts       |  26 +++
 .../binman/test/vendor/rockchip_rkboot_missing.dts |  20 +++
 tools/binman/test/vendor/rockchip_rkboot_norc4.dts |  26 +++
 6 files changed, 329 insertions(+)

diff --git a/scripts/pylint.base b/scripts/pylint.base
index a0a473b6d99..e8e6abe5158 100644
--- a/scripts/pylint.base
+++ b/scripts/pylint.base
@@ -193,6 +193,7 @@ tools_binman_etype_nxp_imx8mimage 0.00
 tools_binman_etype_opensbi 0.00
 tools_binman_etype_powerpc_mpc85xx_bootpg_resetvec 0.00
 tools_binman_etype_pre_load 3.68
+tools_binman_etype_rockchip_rkboot 7.28
 tools_binman_etype_rockchip_tpl 0.00
 tools_binman_etype_scp 0.00
 tools_binman_etype_section 6.04
diff --git a/tools/binman/etype/rockchip_rkboot.py b/tools/binman/etype/rockchip_rkboot.py
new file mode 100644
index 00000000000..7bb3b7df6f6
--- /dev/null
+++ b/tools/binman/etype/rockchip_rkboot.py
@@ -0,0 +1,191 @@
+# SPDX-License-Identifier: GPL-2.0+
+#
+# Entry-type module for Rockchip RKBOOT MaskROM loader images
+
+import datetime
+import os
+import struct
+
+from binman.entry import Entry
+from binman.etype.section import Entry_section
+from dtoc import fdt_util
+from u_boot_pylib import tools
+
+RKBOOT_TAG = 0x544F4F42  # "BOOT"
+RKBOOT_HEAD_SIZE = 102
+RKBOOT_ENTRY_SIZE = 57
+RKBOOT_ENTRY_471 = 1
+RKBOOT_ENTRY_472 = 2
+RKBOOT_ENTRY_ALIGN = 2048
+RKBOOT_DELAY_471_MS = 1
+
+RK_RC4_KEY = bytes((
+    0x7c, 0x4e, 0x03, 0x04, 0x55, 0x05, 0x09, 0x07,
+    0x2d, 0x2c, 0x7b, 0x38, 0x17, 0x0d, 0x17, 0x11,
+))
+
+# Rockchip chip identifiers expected in RKBOOT headers where the numeric tag
+# cannot be derived directly from the last four characters of the SoC name.
+CHIP_IDS = {
+    'rk3066': 0x60,        # RK30
+    'rk322x': 0x33323241,  # 322A
+    'rk3288': 0x33323041,  # 320A
+    'rk3328': 0x33323248,  # 322H
+    'rk3368': 0x33333041,  # 330A
+    'rk3399': 0x33333043,  # 330C
+    'rk3506': 0x33353046,  # 350F
+}
+
+
+def _build_crc32_table():
+    """Build Rockchip's MSB-first CRC-32 lookup table (poly 0x04C10DB7).
+
+    Rockchip RKBOOT uses a non-reflected MSB-first CRC-32 with initial value 0
+    rather than IEEE 802.3 reflected CRC-32 (zlib.crc32).
+    """
+    table = []
+    for i in range(256):
+        crc = i << 24
+        for _ in range(8):
+            if crc & 0x80000000:
+                crc = ((crc << 1) ^ 0x04C10DB7) & 0xFFFFFFFF
+            else:
+                crc = (crc << 1) & 0xFFFFFFFF
+        table.append(crc)
+    return table
+
+
+_CRC32_TABLE = _build_crc32_table()
+
+
+def rk_crc32(data):
+    """Compute Rockchip's custom MSB-first CRC-32 over data."""
+    crc = 0
+    for byte in data:
+        idx = ((crc >> 24) ^ byte) & 0xFF
+        crc = ((crc << 8) ^ _CRC32_TABLE[idx]) & 0xFFFFFFFF
+    return crc
+
+
+def rk_rc4(data):
+    """Encrypt/decrypt data using Rockchip's fixed 16-byte RC4 key."""
+    sbox = list(range(256))
+    j = 0
+    for i in range(256):
+        j = (j + sbox[i] + RK_RC4_KEY[i & 0x0F]) & 0xFF
+        sbox[i], sbox[j] = sbox[j], sbox[i]
+
+    out = bytearray(len(data))
+    i = 0
+    j = 0
+    for idx, byte in enumerate(data):
+        i = (i + 1) & 0xFF
+        j = (j + sbox[i]) & 0xFF
+        sbox[i], sbox[j] = sbox[j], sbox[i]
+        out[idx] = byte ^ sbox[(sbox[i] + sbox[j]) & 0xFF]
+    return bytes(out)
+
+
+def _pad_align(data):
+    """Pad data with zero bytes up to a multiple of RKBOOT_ENTRY_ALIGN."""
+    return data + bytes(tools.align(len(data), RKBOOT_ENTRY_ALIGN) - len(data))
+
+
+def _chip_id_from_name(name):
+    """Map a Rockchip SoC name (e.g. 'rk3399', 'rk3588') to its RKBOOT ID."""
+    key = name.lower()
+    if key in CHIP_IDS:
+        return CHIP_IDS[key]
+    tag = key.upper()[-4:].rjust(4, '0').encode('ascii')
+    return struct.unpack('>I', tag)[0]
+
+
+def _make_entry(entry_type, name, offset, size, delay_ms):
+    """Pack a single 57-byte RKBOOT entry descriptor."""
+    name_utf16 = name.encode('utf-16-le')[:40].ljust(40, b'\x00')
+    return struct.pack('<BI40sIII', RKBOOT_ENTRY_SIZE, entry_type,
+                       name_utf16, offset, size, delay_ms)
+
+
+class Entry_rockchip_rkboot(Entry_section):
+    """Rockchip RKBOOT MaskROM loader container
+
+    Properties / Entry arguments:
+        - chip: Rockchip SoC name (e.g. "rk3399"), used for the RKBOOT chip
+          ID. The stages are RC4-encrypted unless this is an RK35xx SoC.
+
+    This entry wraps ``code471`` (TPL / DDR init) and ``code472`` (SPL +
+    FIT payload) subnodes into a Rockchip ``BOOT`` (RKBOOT) container image
+    suitable for ``rkdeveloptool db`` without proprietary ``boot_merger``.
+    """
+
+    def __init__(self, section, etype, node):
+        super().__init__(section, etype, node)
+        self.chip_id = 0
+        self.use_rc4 = True
+
+    def ReadNode(self):
+        super().ReadNode()
+        chip = fdt_util.GetString(self._node, 'chip', 'rk3399')
+        self.chip_id = _chip_id_from_name(chip)
+        # Pre-RK35xx BootROMs RC4-decrypt USB 0x0471/0x0472 transfers
+        self.use_rc4 = not chip.lower().startswith('rk35')
+
+    def SetImagePos(self, image_pos):
+        """Resolve symbols inside code471/code472 relative to address 0.
+
+        BootROM loads code471 and code472 independently to SRAM/DRAM rather
+        than at their file offsets inside the RKBOOT container.
+        """
+        Entry.SetImagePos(self, image_pos)
+        for entry in self._entries.values():
+            entry.SetImagePos(-(entry.offset or 0))
+
+    def BuildSectionData(self, required):
+        code471_entry = self._entries.get('code471')
+        code472_entry = self._entries.get('code472')
+        if not code471_entry or not code472_entry:
+            self.Raise('rockchip-rkboot requires code471 and code472 subnodes')
+
+        raw471 = code471_entry.GetData(required)
+        raw472 = code472_entry.GetData(required)
+        if not required and (raw471 is None or raw472 is None):
+            return None
+
+        data471 = _pad_align(raw471)
+        data472 = _pad_align(raw472)
+        if self.use_rc4:
+            data471 = rk_rc4(data471)
+            data472 = rk_rc4(data472)
+
+        epoch = os.environ.get('SOURCE_DATE_EPOCH')
+        if epoch:
+            ts = datetime.datetime.fromtimestamp(int(epoch),
+                                                 datetime.timezone.utc)
+        else:
+            ts = datetime.datetime(2000, 1, 1, tzinfo=datetime.timezone.utc)
+
+        off_471_entry = RKBOOT_HEAD_SIZE
+        off_472_entry = off_471_entry + RKBOOT_ENTRY_SIZE
+        off_loader_entry = off_472_entry + RKBOOT_ENTRY_SIZE
+        off_471_data = off_loader_entry
+        off_472_data = off_471_data + len(data471)
+
+        # Tag, size, versions, date, chip ID; then count, offset and size of
+        # the 471, 472 and (unused) loader entries; sign flag and RC4 flag
+        # (0 = RC4 enabled)
+        head = struct.pack('<IHIIH5BI', RKBOOT_TAG, RKBOOT_HEAD_SIZE,
+                           0, 0x01000000, ts.year, ts.month, ts.day,
+                           ts.hour, ts.minute, ts.second, self.chip_id)
+        head += struct.pack('<BIBBIBBIB', 1, off_471_entry, RKBOOT_ENTRY_SIZE,
+                            1, off_472_entry, RKBOOT_ENTRY_SIZE,
+                            0, off_loader_entry, RKBOOT_ENTRY_SIZE)
+        head += struct.pack('<BB57s', 0, 0 if self.use_rc4 else 1, bytes(57))
+
+        e471 = _make_entry(RKBOOT_ENTRY_471, 'u-boot-tpl', off_471_data,
+                           len(data471), RKBOOT_DELAY_471_MS)
+        e472 = _make_entry(RKBOOT_ENTRY_472, 'u-boot-spl', off_472_data,
+                           len(data472), 0)
+
+        payload = head + e471 + e472 + data471 + data472
+        return payload + struct.pack('<I', rk_crc32(payload))
diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index 567ffa96b2b..0e017359ae0 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -36,6 +36,7 @@ from dtoc import fdt_util
 from binman.etype import fdtmap
 from binman.etype import image_header
 from binman.etype import nxp_imx93cst
+from binman.etype import rockchip_rkboot
 from binman.image import Image
 from u_boot_pylib import command
 from u_boot_pylib import terminal
@@ -8879,5 +8880,69 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         self.assertEqual(parent, dtb.LookupPhandle(parent_phandle))
         self.assertEqual(child, dtb.LookupPhandle(child_phandle))
 
+    def _GetRkbootStages(self, data):
+        """Get the code471 and code472 data from an RKBOOT image"""
+        start = (rockchip_rkboot.RKBOOT_HEAD_SIZE +
+                 2 * rockchip_rkboot.RKBOOT_ENTRY_SIZE)
+        return data[start:start + 2048], data[start + 2048:start + 4096]
+
+    def testPackRockchipRkboot(self):
+        """Test packing a Rockchip RKBOOT MaskROM container with RC4"""
+        self._SetupTplElf()
+        self._SetupSplElf()
+        with unittest.mock.patch.dict(os.environ):
+            os.environ.pop('SOURCE_DATE_EPOCH', None)
+            data = self._DoReadFile('vendor/rockchip_rkboot.dts')
+
+        # Header tag, chip ID (rk3399 -> 330C), default year 2000, RC4 on
+        tag, head_size, _, _, year = struct.unpack_from('<IHIIH', data, 0)
+        self.assertEqual(rockchip_rkboot.RKBOOT_TAG, tag)
+        self.assertEqual(rockchip_rkboot.RKBOOT_HEAD_SIZE, head_size)
+        self.assertEqual(2000, year)
+        self.assertEqual(0x33333043, struct.unpack_from('<I', data, 21)[0])
+        self.assertEqual(0, data[44])
+
+        # Rockchip MSB-first CRC-32 trailer
+        self.assertEqual(rockchip_rkboot.rk_crc32(data[:-4]),
+                         struct.unpack('<I', data[-4:])[0])
+
+        # RC4-encrypted, 2 KiB-aligned code471 and code472
+        enc471, enc472 = self._GetRkbootStages(data)
+        self.assertTrue(rockchip_rkboot.rk_rc4(enc471).startswith(
+            U_BOOT_TPL_DATA))
+        self.assertTrue(rockchip_rkboot.rk_rc4(enc472).startswith(
+            U_BOOT_SPL_DATA))
+
+        # SOURCE_DATE_EPOCH sets the timestamp
+        with unittest.mock.patch.dict(os.environ,
+                                      {'SOURCE_DATE_EPOCH': '1700000000'}):
+            data = self._DoReadFile('vendor/rockchip_rkboot.dts')
+        self.assertEqual(2023, struct.unpack_from('<H', data, 14)[0])
+
+        # Nothing is built until all stages have data
+        rkboot = control.images['image'].GetEntries()['rockchip-rkboot']
+        code471 = rkboot.GetEntries()['code471']
+        with unittest.mock.patch.object(code471, 'GetData', return_value=None):
+            self.assertIsNone(rkboot.BuildSectionData(False))
+
+    def testPackRockchipRkbootNoRc4(self):
+        """Test packing an RK3588 unencrypted RKBOOT container"""
+        self._SetupTplElf()
+        self._SetupSplElf()
+        data = self._DoReadFile('vendor/rockchip_rkboot_norc4.dts')
+        self.assertEqual(0x33353838, struct.unpack_from('<I', data, 21)[0])
+        self.assertEqual(1, data[44])  # RC4 disabled
+
+        raw471, raw472 = self._GetRkbootStages(data)
+        self.assertTrue(raw471.startswith(U_BOOT_TPL_DATA))
+        self.assertTrue(raw472.startswith(U_BOOT_SPL_DATA))
+
+    def testPackRockchipRkbootMissing(self):
+        """Test that missing code471/code472 raises an error"""
+        self._SetupTplElf()
+        with self.assertRaises(ValueError) as e:
+            self._DoReadFile('vendor/rockchip_rkboot_missing.dts')
+        self.assertIn('requires code471 and code472 subnodes', str(e.exception))
+
 if __name__ == "__main__":
     unittest.main()
diff --git a/tools/binman/test/vendor/rockchip_rkboot.dts b/tools/binman/test/vendor/rockchip_rkboot.dts
new file mode 100644
index 00000000000..9acb41a86a6
--- /dev/null
+++ b/tools/binman/test/vendor/rockchip_rkboot.dts
@@ -0,0 +1,26 @@
+// SPDX-License-Identifier: GPL-2.0+
+
+/dts-v1/;
+
+/ {
+	#address-cells = <1>;
+	#size-cells = <1>;
+
+	binman {
+		rockchip-rkboot {
+			chip = "rk3399";
+
+			code471 {
+				type = "section";
+				u-boot-tpl {
+				};
+			};
+
+			code472 {
+				type = "section";
+				u-boot-spl {
+				};
+			};
+		};
+	};
+};
diff --git a/tools/binman/test/vendor/rockchip_rkboot_missing.dts b/tools/binman/test/vendor/rockchip_rkboot_missing.dts
new file mode 100644
index 00000000000..8f1172823a1
--- /dev/null
+++ b/tools/binman/test/vendor/rockchip_rkboot_missing.dts
@@ -0,0 +1,20 @@
+// SPDX-License-Identifier: GPL-2.0+
+
+/dts-v1/;
+
+/ {
+	#address-cells = <1>;
+	#size-cells = <1>;
+
+	binman {
+		rockchip-rkboot {
+			chip = "rk3399";
+
+			code471 {
+				type = "section";
+				u-boot-tpl {
+				};
+			};
+		};
+	};
+};
diff --git a/tools/binman/test/vendor/rockchip_rkboot_norc4.dts b/tools/binman/test/vendor/rockchip_rkboot_norc4.dts
new file mode 100644
index 00000000000..97039428b0c
--- /dev/null
+++ b/tools/binman/test/vendor/rockchip_rkboot_norc4.dts
@@ -0,0 +1,26 @@
+// SPDX-License-Identifier: GPL-2.0+
+
+/dts-v1/;
+
+/ {
+	#address-cells = <1>;
+	#size-cells = <1>;
+
+	binman {
+		rockchip-rkboot {
+			chip = "rk3588";
+
+			code471 {
+				type = "section";
+				u-boot-tpl {
+				};
+			};
+
+			code472 {
+				type = "section";
+				u-boot-spl {
+				};
+			};
+		};
+	};
+};

-- 
2.56.1


