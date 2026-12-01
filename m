Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71FA5606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 14:26:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YBAAYvJ0;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QAIaFWM4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0A74381091;
	Tue,  1 Dec 2026 14:26:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xfI5MfWIXeLK; Tue,  1 Dec 2026 14:26:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EF01481016
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796135182;
	b=YCrnzGdEUdTL3uZGrVDbBs5pdVLsJfaJT9jO/acmKHoP+k6SJi01C2QM7IT+NYjKHO3U
	 PWwa+w1+lzCH2wahi5ywMj2qpntNOhJDHGXe/ZSX0Bqvn1f3E0waU/Gi526RSrwn3Ph6F
	 6nI5DUjDZ5zaRBd7ad3Bw5z6NEPKqIH4oR7OrqfZo+qUkn7l9UdXd6YC23LnqqjJf6Dbh
	 ga83yG8m+wGrMpRHdqYUqh2Bda9DHp+hCBcHhtDjdu/0WvKMsePmP4PCA+SRuRq9J87Xv
	 0Wzoz8OJM611SVsexSKVBZGDOPIX8tD1EZ0tCQECBXF7+3eZt9BDUB7s55U1VfZCoWw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796135182;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=z7stIVyzyNAEBSubNVlqHTXoO4CyMf/LEYwu4ANPU2A=;
	b=bicU8v8l4gm/q2VZM4ZhUfydchKVwat+aIcjfJHto0aOEBi2GF9mBqW4ToOb/+ZRC99g
	 SpyOVshNQKk2K5zmrd7373Ph84f9V64Gjd8iPDqOgmK0wAnXy+6LRPwFcPqkEnr8JPzM9
	 KemuUwQ4RHQNytphLR+glGHPPtBwjj6tOCE2ImC7oj1xM5H6eazNlnhMQieJbJyqc1uvZ
	 h2Acum6AnzsuyEB92AIsGWApExDJAAossQzDHAo2zUqXkBZ1WcflNFwCXC1fLXOnvXrXH
	 7bVt/+ADXRedr0efJbckUyUCLcdsXF5Ds+5xYMvRLisjTQ2cxaJiFUTZ8OoZgzZpuMg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796135182;
	bh=z7stIVyzyNAEBSubNVlqHTXoO4CyMf/LEYwu4ANPU2A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YBAAYvJ0R1vwOsbqA2qnx9Z/gcMYIMm/+Sq/38OTBVij1f6b3D/HJbBLT4Qbc+FOr
	 kypor9nI0gqaspBUDI7FSRavlpncbwM64tcO9DbYm98PvWSB3VOvVGRLFaErTTQN6q
	 ZMCCvjhHKbVxszB9ABJZXIwyWWOMBQcZ46fbeXZRngp//1jOFWtDKjQ42BdlPfnYsL
	 OtV3t0rvL0hYbhSIEtNtTU7CcDNLxIumQV/HJoGVBZFsWx2mBBlm6sWUmjm/ziCU6V
	 czYE5oxvWu8nKT3xhlq+EAbiQgXcOSh5YptznoZ84o5SZazjiYvUowxQ8mqy6OhYSJ
	 QMlhckFPLVIHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EF01481016;
	Tue,  1 Dec 2026 14:26:21 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D0001325
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:26:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C1C4A40211
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:26:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2kKS2pOepVOa for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 14:26:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6025340079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::a35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::a35; helo=mail-vk1-xa35.google.com;
 envelope-from=hfranco@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=QAIaFWM4
Received: from mail-vk1-xa35.google.com (mail-vk1-xa35.google.com
 [IPv6:2607:f8b0:4864:20::a35])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6025340079
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:26:18 +0000 (UTC)
Received: by mail-vk1-xa35.google.com with SMTP id
 71dfb90a1353d-5ee27c9eec0so3862749e0c.2
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 06:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796135177; x=1796739977;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=z7stIVyzyNAEBSubNVlqHTXoO4CyMf/LEYwu4ANPU2A=;
 b=QAIaFWM40R1rsmfng0BXE7KVTj+hbmXrtdk6g2MJmI7Ogk4m0wHlcUu1R8qjy4BAFe
 BiVdrZclOJ2WehVzb2iSmBVlEbjWduAYoMTMXA20gMYK6Pn7rO6IZvJcfr87N2e4JlK/
 u/Lrk+sEDnTk7hGU5xEVqeflIOdhLUtfK3BT8yE9pxvb31zSBPo7xWiMNtfAtHesiMgP
 I5DTupzsJ2zosMPtdIPBco92JfAK/L8nlzC+DjhuWahCWe/GkXIVwy/dVX1tNOeQDK6R
 jMJs1SVIpRKjm4uIrYX9QakUdieA1kdEN85NxPnCiMvdV7aBxn4Nrmmoevaxu7o81koK
 CPUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796135177; x=1796739977;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=z7stIVyzyNAEBSubNVlqHTXoO4CyMf/LEYwu4ANPU2A=;
 b=bfsUITl0RJifslKBRaO8Fx7Pqj3nhOLqz4n9bke4SYbVPTjpaWhQajXMwM0snbhmyS
 +nGKqVG1ecjWLyhceWao60E5zwSCYs7ocOzh32m+75QyNBRG7ZZLu1RFbabmpQp+Et/Q
 dMfgMchr9MJY6cTDSN6MmLQIqwHLii3vKhMCJlNZJMIsf0A7OKgIyKWNlLPWIm46wg67
 CvU6aCEL/S6IphofwcbzFDXbolOBOj8OcSU/nOYuOMMmv53LYIqS6gTgFJ86iIOskAzn
 PmUMfCioqAm/GjMf4jR1pJzm+N+Gd3zBJEzY8jYG3TtfPWDcDcgaO+LJiliyXNvX0WyP
 NYSQ==
X-Gm-Message-State: APuU4Z98gTAuAMqhOdQ8Fx78iyNOGKU2l9eIcpFncMzzNm6TBOKyKqek
 u2U9yvFrWrZ2mjvPwk0zWPO4UajSaop5mXNXHf8FmffC4prFcdR3gdRbRaZtuIPkYtM=
X-Gm-Gg: AZFdTZdut2+7K+i4rvzkyyk/OBUubPvPM4PHfJ9wLNlcDeM3oUgqK+wSkEYJ1Eg750J
 f4eMkSd26gf+ABgVyjPAHTj6efLo0WaaeWPogD6G0qfcJ767h8OgvNuV8GmufqzmJLvaWPMTpFQ
 OT7fhYs4ia+jHtdTvYRDZtb0/wciaMMEblwWV1AQlI42XMo/ZIboNxI2Q9HB/QohAa9JSdXNO+R
 HxrZDVxNN2W4pItqS5JPhLoR1zs2+ZHpQ3iIqroh8axQQidxv1km7DoWlbxVwyOYsPHWpU8kWMv
 V3aDaCRcNSu9XxnylK0TsATeMxLtOUkRY6KFH+qvZrNDNOg2hezks3OCbebEJxwrDiR7yAe9gfL
 wcxrrvgCK0g4yByHXFvs2kIgLzaZiYEnSXBeFfL4Frv8Ohrr3Hrk7hSOtc3ASN43sN2GGAOa+5z
 Juis9sbqVNLYeCbvtGuKrDz8ry3Yyistz9ixe8zJtjFvMpT5SMh2pQ+IopSBZ9jpPwHi5EWLuNA
 odUnMmzTcOS8+Ep5vLESWTwGq/XPoBYq9XcJu1PshbdBNpQ/mR1qJvka55V0UcBlpc6HPHmZe3u
 8IpI3jXyBFyqjWgpKEM4/HUatQaUHg40NuWy/0Qafy0vJuzbH3FiDLbeyqCOQJgnqwKmka3c/d2
 B4VcoRCjUiA==
X-Received: by 2002:a05:6122:1816:b0:5c9:a60d:327a with SMTP id
 71dfb90a1353d-5ee8af1ada5mr23296906e0c.14.1796135177323; 
 Tue, 01 Dec 2026 06:26:17 -0800 (PST)
Received: from [127.0.1.1] ([2804:14c:4c5:8bf0:2981:b589:f3d:704d])
 by smtp.gmail.com with ESMTPSA id
 71dfb90a1353d-5ee91a4e0cfsm36130359e0c.13.2026.12.01.06.26.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:26:16 -0800 (PST)
From: Hiago De Franco <hfranco@baylibre.com>
Date: Tue, 01 Dec 2026 11:25:41 -0300
Subject: [PATCH v2 1/9] binman: add Sophgo CV18xx FIP entry type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-milkv-duo-spl-v2-1-23f9131f7b73@baylibre.com>
References: <20261201-milkv-duo-spl-v2-0-23f9131f7b73@baylibre.com>
In-Reply-To: <20261201-milkv-duo-spl-v2-0-23f9131f7b73@baylibre.com>
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>
Cc: Tom Rini <trini@konsulko.com>, Leo Liang <leo.liang@sifive.com>, 
 Tim Ouyang <tim609@andestech.com>, 
 Kongyang Liu <seashell11234455@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Lukasz Majewski <lukma@nabladev.com>, Zhuxu Ran <zhuxu_ran@zohomail.com>, 
 Andrei Lalaev <andrey.lalaev@gmail.com>, 
 =?utf-8?q?Jo=C3=A3o_Paulo_Gon=C3=A7alves?= <jpaulo.silvagoncalves@gmail.com>
X-Mailer: b4 0.14.2
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a binman entry type that builds the FIP image loaded by the
BootROM of the Sophgo CV180x/CV181x SoCs named fip.bin.

The image reuses the layout produced by the vendor fiptool: a 4KiB
param1 header with size and CRC-16/XMODEM checksums, followed by a
32-byte BL2 header (first instruction jumps over it). Unlike the
vendor tool, only the entry's subnodes (typically u-boot-spl) are
packed as BL2, since the BootROM does not use the BLCP, param2,
monitor or second stage loader it also supports.

Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
Reviewed-by: Simon Glass <sjg@chromium.org>
---
 tools/binman/etype/sophgo_cv18xx_fip.py            | 89 ++++++++++++++++++++++
 tools/binman/ftest.py                              | 54 +++++++++++++
 tools/binman/test/vendor/sophgo_cv18xx_fip.dts     | 18 +++++
 .../test/vendor/sophgo_cv18xx_fip_bad_offset.dts   | 16 ++++
 .../test/vendor/sophgo_cv18xx_fip_collection.dts   | 19 +++++
 5 files changed, 196 insertions(+)

diff --git a/tools/binman/etype/sophgo_cv18xx_fip.py b/tools/binman/etype/sophgo_cv18xx_fip.py
new file mode 100644
index 0000000000000000000000000000000000000000..6fb189d2616f91230feb5c3a9333e704db28d0ff
--- /dev/null
+++ b/tools/binman/etype/sophgo_cv18xx_fip.py
@@ -0,0 +1,89 @@
+# SPDX-License-Identifier: GPL-2.0+
+# Copyright (c) 2026, Hiago De Franco <hfranco@baylibre.com>
+#
+# Entry-type module for the Sophgo CV18xx BootROM FIP image
+#
+
+import binascii
+import struct
+
+from binman.etype.section import Entry_section
+from u_boot_pylib import tools
+
+FIP_ALIGN = 0x200
+PARAM1_SIZE = 0x1000
+
+# jal zero, +32: jump over the BL2 header expected by the BootROM
+BL2_HEADER = struct.pack('<I', 0x0200006f) + tools.get_bytes(0, 28)
+
+# The subnodes follow param1 and the BL2 header
+SPL_OFFSET = PARAM1_SIZE + len(BL2_HEADER)
+
+# Empty register list, only the "scan start" terminator
+CHIP_CONF = struct.pack('<II', 0xffffffa0, 0xffffffff)
+
+
+def fip_cksum(data):
+    """CRC-16/XMODEM followed by the 0xcafe marker"""
+    return struct.pack('<HH', binascii.crc_hqx(data, 0), 0xcafe)
+
+
+class Entry_sophgo_cv18xx_fip(Entry_section):
+    """Sophgo CV18xx FIP image
+
+    This creates the FIP image loaded by the BootROM of the Sophgo CV180x and
+    CV181x SoCs, named fip.bin. The subnodes, typically just u-boot-spl, form
+    the BL2 image, which the BootROM loads into SRAM and runs::
+
+        sophgo-cv18xx-fip {
+            u-boot-spl {
+            };
+        };
+
+    The image contains:
+
+    - param1: 4KiB header with the BL2 size and checksums, read by the BootROM
+    - BL2: a 32-byte header whose first instruction jumps over it, followed by
+      the subnodes, aligned to 512 bytes
+
+    Unlike the vendor fiptool, no BLCP, param2, monitor or second stage loader
+    is packed, as the BootROM does not use them: SPL loads the next stages
+    itself, e.g. from a FIT placed after this entry.
+    """
+
+    def _PackEntries(self):
+        """Pack the subnodes after param1 and the BL2 header"""
+        offset = SPL_OFFSET
+        for entry in self.GetEntries().values():
+            offset = entry.Pack(offset)
+        return offset
+
+    def BuildSectionData(self, required):
+        data = super().BuildSectionData(required)
+        if data is None:
+            return None
+
+        # Once packed, the subnodes are preceded by the space reserved for
+        # param1 and the BL2 header, which is filled in below
+        entries = self.GetEntries().values()
+        if all(entry.offset is not None for entry in entries):
+            if any(entry.offset < SPL_OFFSET for entry in entries):
+                self.Raise('Subnodes must be placed at %#x or later' %
+                           SPL_OFFSET)
+            data = data[SPL_OFFSET:]
+
+        bl2 = BL2_HEADER + data
+        bl2 += tools.get_bytes(0, tools.align(len(bl2), FIP_ALIGN) - len(bl2))
+
+        param1 = bytearray(PARAM1_SIZE)
+        param1[0x00:0x08] = b'CVBL01\n\0'
+        param1[0x90:0xb4] = tools.get_bytes(0xff, 36)           # NOR_INFO
+        struct.pack_into('<I', param1, 0xbc, len(CHIP_CONF))    # CHIP_CONF_SIZE
+        param1[0xc0:0xc4] = fip_cksum(b'')                      # BLCP_IMG_CKSUM
+        param1[0xd4:0xd8] = fip_cksum(bl2)                      # BL2_IMG_CKSUM
+        struct.pack_into('<I', param1, 0xd8, len(bl2))          # BL2_IMG_SIZE
+        param1[0xe8:0xe8 + len(CHIP_CONF)] = CHIP_CONF
+        # PARAM_CKSUM covers NAND_INFO up to the signatures
+        param1[0x0c:0x10] = fip_cksum(param1[0x10:0x800])
+
+        return bytes(param1) + bl2
diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index 567ffa96b2b4bc62f7ff53d9b47bafea44a5a072..295739a742f93df7d43523149142f754250f989c 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -6,6 +6,7 @@
 #
 #    python -m unittest func_test.TestFunctional.testHelp
 
+import binascii
 import collections
 import configparser
 import glob
@@ -5614,6 +5615,59 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         self.assertIn("Node '/binman/renesas-rcar4-sa0': SRAM data longer than 966656 Bytes",
                       str(exc.exception))
 
+    def testSophgoCv18xxFip(self):
+        """Test that binman can produce a Sophgo CV18xx FIP image"""
+        def cksum(buf):
+            return struct.pack('<HH', binascii.crc_hqx(buf, 0), 0xcafe)
+
+        self._SetupSplElf()
+        data = self._DoReadFileRealDtb('vendor/sophgo_cv18xx_fip.dts')
+
+        # param1
+        self.assertEqual(b'CVBL01\n\0', data[:8])
+        self.assertEqual(cksum(data[0x10:0x800]), data[0xc:0x10])
+        self.assertEqual(tools.get_bytes(0xff, 36), data[0x90:0xb4])
+        self.assertEqual(struct.pack('<I', 8), data[0xbc:0xc0])
+        self.assertEqual(cksum(b''), data[0xc0:0xc4])
+        bl2 = data[0x1000:0x1200]
+        self.assertEqual(cksum(bl2), data[0xd4:0xd8])
+        self.assertEqual(struct.pack('<I', len(bl2)), data[0xd8:0xdc])
+        self.assertEqual(struct.pack('<II', 0xffffffa0, 0xffffffff),
+                         data[0xe8:0xf0])
+
+        # BL2: header, SPL and padding to 512 bytes
+        spl_end = 0x20 + len(U_BOOT_SPL_DATA)
+        self.assertEqual(struct.pack('<I', 0x0200006f) +
+                         tools.get_bytes(0, 28), bl2[:0x20])
+        self.assertEqual(U_BOOT_SPL_DATA, bl2[0x20:spl_end])
+        self.assertEqual(tools.get_bytes(0, 0x200 - spl_end), bl2[spl_end:])
+
+        fip = control.images['image'].GetEntries()['sophgo-cv18xx-fip']
+        self.assertEqual(0x1200, fip.size)
+        spl = fip.GetEntries()['u-boot-spl']
+        self.assertEqual(0x1020, spl.offset)
+        self.assertEqual(0x1020, spl.image_pos)
+
+        image_fname = tools.get_output_filename('image.bin')
+        self.assertEqual(U_BOOT_SPL_DATA,
+                         control.ReadEntry(image_fname,
+                                           'sophgo-cv18xx-fip/u-boot-spl'))
+
+    def testSophgoCv18xxFipCollection(self):
+        """Test using a Sophgo CV18xx FIP image in a collection"""
+        self._SetupSplElf()
+        data = self._DoReadFile('vendor/sophgo_cv18xx_fip_collection.dts')
+        self.assertEqual(data[:0x1200], data[0x1200:])
+
+    def testSophgoCv18xxFipBadOffset(self):
+        """Test a Sophgo CV18xx FIP subnode overlapping the headers"""
+        self._SetupSplElf()
+        with self.assertRaises(ValueError) as exc:
+            self._DoReadFile('vendor/sophgo_cv18xx_fip_bad_offset.dts')
+        self.assertIn(
+            "Node '/binman/sophgo-cv18xx-fip': Subnodes must be placed at 0x1020 or later",
+            str(exc.exception))
+
     def testFitFdtOper(self):
         """Check handling of a specified FIT operation"""
         entry_args = {
diff --git a/tools/binman/test/vendor/sophgo_cv18xx_fip.dts b/tools/binman/test/vendor/sophgo_cv18xx_fip.dts
new file mode 100644
index 0000000000000000000000000000000000000000..7bec144e2b7aec9bf0130955bff3132f1dc334c1
--- /dev/null
+++ b/tools/binman/test/vendor/sophgo_cv18xx_fip.dts
@@ -0,0 +1,18 @@
+// SPDX-License-Identifier: GPL-2.0+
+
+/dts-v1/;
+
+/ {
+	#address-cells = <1>;
+	#size-cells = <1>;
+
+	binman {
+		sophgo-cv18xx-fip {
+			u-boot-spl {
+			};
+		};
+
+		fdtmap {
+		};
+	};
+};
diff --git a/tools/binman/test/vendor/sophgo_cv18xx_fip_bad_offset.dts b/tools/binman/test/vendor/sophgo_cv18xx_fip_bad_offset.dts
new file mode 100644
index 0000000000000000000000000000000000000000..8c0b68008e2bdf9f1a4191916e0ad53652fd7b0e
--- /dev/null
+++ b/tools/binman/test/vendor/sophgo_cv18xx_fip_bad_offset.dts
@@ -0,0 +1,16 @@
+// SPDX-License-Identifier: GPL-2.0+
+
+/dts-v1/;
+
+/ {
+	#address-cells = <1>;
+	#size-cells = <1>;
+
+	binman {
+		sophgo-cv18xx-fip {
+			u-boot-spl {
+				offset = <0>;
+			};
+		};
+	};
+};
diff --git a/tools/binman/test/vendor/sophgo_cv18xx_fip_collection.dts b/tools/binman/test/vendor/sophgo_cv18xx_fip_collection.dts
new file mode 100644
index 0000000000000000000000000000000000000000..a13cb7b7ba69e73b06f0ef683341877b6e0126e2
--- /dev/null
+++ b/tools/binman/test/vendor/sophgo_cv18xx_fip_collection.dts
@@ -0,0 +1,19 @@
+// SPDX-License-Identifier: GPL-2.0+
+
+/dts-v1/;
+
+/ {
+	#address-cells = <1>;
+	#size-cells = <1>;
+
+	binman {
+		collection {
+			content = <&fip>;
+		};
+
+		fip: sophgo-cv18xx-fip {
+			u-boot-spl {
+			};
+		};
+	};
+};

-- 
2.47.3

