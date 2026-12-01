Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5FA606A325
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 14:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iJQOBrLx;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BTgsHl5i
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C4A3E6083D;
	Tue,  1 Dec 2026 14:26:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NbsPEQKEXC21; Tue,  1 Dec 2026 14:26:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9EBD6608FC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796135213;
	b=mnTLV/DFt/JUFqqjcCW/cDpXWL3OyDKnRjopl+9gI+KkA4wXYHADQW9YNktkTu8Ugcyj
	 cFRGxmBjl1lbuWTDlfHXQ8r3LZqvq37RPojsSlCbnaWRDbXh7gOmVL8ZlOj7I+Ry0GT8r
	 FQxDVJmWZDu6c2rYHRdYXQmCSyRbpJho59ZgRDhlvskbOoDXR2qYKU1tgSbYsXItYT7qx
	 tAsvjWLsvY+x4X2V/h4EQRrxh07mmRbKuS6SQFd/cn9cZwY9lcblWx6wSfHVFM+XUtV9V
	 FjKZDPKATEEN9q6JgX6tqwFYETxifmCtPf4GFfzpX8WHneqifYbIgvfHEuKp0CjmfLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796135213;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=6MQwclVmCGzyx4ZYoy3q7p9DY1JBuz53rm+Bi3XOhqc=;
	b=UIynOqtR5GN93uSlrkQXwIp2qiEOsDrJV/TNNfp/wjIFbhMWYTylNeH6zE+Q22pP0FOC
	 CoVMsFmrSW6lREcSUd3wzsyMYNESAxxHGS9qyRQC+1bLU6tfzbmVrAg8dRt2rjQCJ3KTK
	 foffgj6Q23uIPUmM8/oQQiXdhMCDaf6cf6IWnaYDnm7uPlFXFEPbrC+anfQSBAb/ZkgQ8
	 B4QVIIefLBKKXvIY4dH4WxqGK1DwrEZ3PdunT05slFyIgy6AQvGbb8vki+NWscCExJRuh
	 EHhgP2yDKKviOHF4XMo6PHEzXs49S3nMh0OOdqOAfREJ7vleOfbCGfl694lLnyVu7Xw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796135213;
	bh=6MQwclVmCGzyx4ZYoy3q7p9DY1JBuz53rm+Bi3XOhqc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iJQOBrLx+J/N/hC/5NsL859HgCsTCI5ayjT+uqGGhzrV42E0OH6ZHlfAc0bJioPjq
	 2qeYVO4XjCEqZzEcKNf6VKDh4VFvTk3oliuvdTOdwdokb0L++u5xbeRQ2q3+05y2Le
	 UWsNnkUteF8zCIoKD6aqCQg6/PKIRGIDtQRvnvF3ZKltYvsJ25T5LGV17xRrrfYUHm
	 eyLt2aXNl3i5STI2y3dUs/jkwuAROyZWoV3Ll5DD3TwW1lh1EYy/Vv5Fl8jA2teJJi
	 +/KEI/4p0Ko20Q4R5SWpyWmqpRubrdda/QZzDj37OUCJf6CDlnid1Hyl02Ys3tiJyA
	 g1ohAtW/9GJpw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9EBD6608FC;
	Tue,  1 Dec 2026 14:26:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B42C92BD
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:26:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A599540211
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:26:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZWykbejzQdFe for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 14:26:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B023A40079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::936"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::936; helo=mail-ua1-x936.google.com;
 envelope-from=hfranco@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=BTgsHl5i
Received: from mail-ua1-x936.google.com (mail-ua1-x936.google.com
 [IPv6:2607:f8b0:4864:20::936])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B023A40079
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:26:51 +0000 (UTC)
Received: by mail-ua1-x936.google.com with SMTP id
 a1e0cc1a2514c-9907a58f14dso3405230241.2
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 06:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796135210; x=1796740010;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6MQwclVmCGzyx4ZYoy3q7p9DY1JBuz53rm+Bi3XOhqc=;
 b=BTgsHl5ipMOG/KtH7soXDWYIJ6nsSVUn04KrGBogxe8K/H+m6+SkLzKSU/kgiC7eGU
 DCSydNWm4e3IH4aKkCH7otdGlF0ThHbfRNl9akLynIYhmVsUNlA5w7mjQD8a768Y/id2
 U4yrBC9QAYfe0XWT8SfKGfSBOi7fAW2N1V5gTVDiXDqwHKxeVrx0rW3THjF/XQ00x4bC
 TIjODrvyi9s3STDsNIa7DbFsxL65MFzmL3BJCuehEdxhnMCYLROGwA6yOBkm8V195Nt9
 32lHhlw3tfYYMNruPFZCg51x4MMa6+m3W8yhs/i4txssR0K10JzAe/MREK1K1OzYw00P
 KsRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796135210; x=1796740010;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6MQwclVmCGzyx4ZYoy3q7p9DY1JBuz53rm+Bi3XOhqc=;
 b=ZpJQN2v5pttTzwpWtK96IzYAOxx7jTYJHhv8sMmsTnje/hAE5UcM857o5nIqjfoyfj
 LTgt2NqhHq3ZlVBllGLFowKWKGcYs3sH1hIYLaNWf14vt3aBSpsyhQJ/xm2hm+KdFNHk
 Yu6RBHs+KX045siUv8W7TvoLs1R1etFao+bxDP9Z9vFMDeF2IkQ/+XkqWYIUCYmrZ94l
 f2YYKL14bMHa3art4E+9Bq2EhsPiflV5PzRXPNegP8mVMtlTQegdvYK1i97CU/Z3G/Cg
 E6+g7RX6moH/n+kXzjivBw7QNQMbWfpJgwdCmjnEIjDbrTPRafhxwJ0vgZ+/CyrgdRQ2
 i5VA==
X-Gm-Message-State: APuU4Z8QvnEE5qf6j+wEPyUAbETB7UDHP09wnANw+54k6gA9AXzDnk0U
 T560YrdS3R/N+eVp07sQIVIuLpfhCqob/VJ+tZHmLGUDqjboF+sZ5n28H+g4ITzCO9E=
X-Gm-Gg: AZFdTZeiV1AMwmmVeCf3FHPpR6otOhjoY94zJd23+11xDgYP6GvqvnTAmLuwjlJbWc2
 14Fq4FJFeIfpbYp92DIi2OkbG1KUbXe1jnqrO5DtsZbiq2ZeNIBY0NKHjhgl+08R/LFkSeUE+a8
 FR2TBn992x0ohfco0L59efLQtd1dQeiS912yhUH8nXv6o6WDTOee9AVyqPLPg+aRK0yz2iG/5dy
 g+tNhLzYG4w+ifRk0XQVqn7PcQVzkdrvfpa6Rq0ykbPGBIWaUOxFziliTE83d5wBH5hMXy7fuvc
 Y+5k7C+BHEsNNY05VVwPoQ2xiiZd2SdyCd2X30XhU3+BzNDk59knYAl0CDBx+xOLzyE++mJXcgg
 88FgtWd4V8+kYQ8ZYkrwWh8PALsaXSptGDZodBSvOeeU/sAlKiQAWgazWfnjLeD1DGWkTHHRjx7
 D4oPGK/+k9gcV2lxq8hQYgXqtJXpmnwDLxJD8yzdsUXxYbYAIhSWCChwMkd0jVLeWWjZNnyZjBz
 b0/J0grIBFoOeUKLm5LW9z2rgyw1c/T2piRT6PBxz/j0F3P/KXTClVZ7uhG0V0FLOOUfbt7qEJU
 TDTNPvBvWy7S6zI0FoVcLABD4sjTVjeMRz8zAWQCRUemgo2qVMNcRUD5eVzcievqGtXpmwNFvGB
 GCPng7UCOU5bsN8o6JU3OIC1TvnF+8SU=
X-Received: by 2002:a05:6122:1784:b0:5ea:b294:f0ab with SMTP id
 71dfb90a1353d-5ee8adf34f8mr23335306e0c.2.1796135209765; 
 Tue, 01 Dec 2026 06:26:49 -0800 (PST)
Received: from [127.0.1.1] ([2804:14c:4c5:8bf0:2981:b589:f3d:704d])
 by smtp.gmail.com with ESMTPSA id
 71dfb90a1353d-5ee91a4e0cfsm36130359e0c.13.2026.12.01.06.26.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:26:49 -0800 (PST)
From: Hiago De Franco <hfranco@baylibre.com>
Date: Tue, 01 Dec 2026 11:25:49 -0300
Subject: [PATCH v2 9/9] doc: board: sophgo: milkv_duo: document the SPL
 boot flow
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-milkv-duo-spl-v2-9-23f9131f7b73@baylibre.com>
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

Update the board documentation now that SPL replaces the vendor
FSBL: OpenSBI is built standalone and passed to the U-Boot build via
OPENSBI=, which produces fip.bin directly instead of u-boot-dtb.bin.

Replace the FSBL + vendor fiptool boot instructions with copying
fip.bin to the SD card, document the SoC boot flow from the BootROM to
U-Boot, and refresh the sample boot log to include the SPL banner.

Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
---
 doc/board/sophgo/milkv_duo.rst | 86 ++++++++++++++++++++++++++----------------
 1 file changed, 53 insertions(+), 33 deletions(-)

diff --git a/doc/board/sophgo/milkv_duo.rst b/doc/board/sophgo/milkv_duo.rst
index d99a945a61f8bd89666dc4a6ed2eb6c12522d7cb..9a6c40e747c44d2a9650edc8936332a280c41fc2 100644
--- a/doc/board/sophgo/milkv_duo.rst
+++ b/doc/board/sophgo/milkv_duo.rst
@@ -14,54 +14,74 @@ Support for the following drivers is already enabled:
 1. ns16550 UART Driver.
 2. Synopsys DesignWare MSHC Driver.
 3. Synopsys DesignWare Ethernet Controller.
+4. SPL with DDR2 initialization.
 
 Building
 ~~~~~~~~
 1. Add the RISC-V toolchain to your PATH.
-2. Setup ARCH & cross compilation environment variable:
+2. Build mainline OpenSBI for the generic platform:
+
+.. code-block:: console
+
+   cd <OpenSBI-dir>
+   PLATFORM=generic CROSS_COMPILE=<riscv64 toolchain prefix> make
+
+This will generate build/platform/generic/firmware/fw_dynamic.bin.
+
+3. Build U-Boot, pointing OPENSBI to the fw_dynamic.bin file:
 
 .. code-block:: console
 
    export CROSS_COMPILE=<riscv64 toolchain prefix>
    cd <U-Boot-dir>
    make milkv_duo_defconfig
-   make
-
-This will generate u-boot-dtb.bin
+   OPENSBI=<OpenSBI-dir>/build/platform/generic/firmware/fw_dynamic.bin make
+
+This will generate fip.bin, the image the BootROM loads. Binman builds it from
+the SPL, with the 32-byte BL2 header the BootROM expects, followed at offset
+0x40000 by a FIT image containing OpenSBI, U-Boot and the device tree. The
+vendor fiptool is not needed.
+
+Boot flow
+~~~~~~~~~
+The CV1800B BootROM always boots from the fip.bin image in the FAT partition
+of the SD card. With this series the image contains U-Boot SPL and, at offset
+0x40000, a FIT image with OpenSBI, U-Boot and the device tree:
+
+1. The BootROM loads the SPL from fip.bin into the 100 KiB VC SRAM at
+   0x3bc00000 and jumps to its entry point.
+2. The SPL enables the C906 caches and T-HEAD ISA extensions, brings up and
+   trains the DDR2 controller and PHY, then loads the FIT image from offset
+   0x40000 of fip.bin through the BootROM ROMAPI.
+3. The SPL jumps to OpenSBI, which runs in M-mode.
+4. OpenSBI starts U-Boot in S-mode. U-Boot reprograms the PLLs and their
+   derived dividers to their nominal rates during board initialization.
+5. U-Boot boots the operating system.
 
 Booting
 ~~~~~~~
-Currently, we rely on vendor FSBL(First Stage Boot Loader) to initialize the
-clock and load the u-boot image, then bootup from it.
-
-Alternatively, to run u-boot-dtb.bin on top of FSBL, follow these steps:
-
-1. Use the vendor-provided tool to create a unified fip.bin file containing
-   FSBL, OpenSBI, and U-Boot.
-
-2. Place the generated fip.bin file into the FAT partition of the SD card.
-
-3. Insert the SD card into the board and power it on.
-
-The board will automatically execute the FSBL from the fip.bin file.
-Subsequently, it will transition to OpenSBI, and finally, OpenSBI will invoke
-U-Boot.
-
+Copy fip.bin to the FAT partition of the SD card, insert the card into the
+board and power it on.
 
 Sample boot log from Milk-V Duo board
 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 .. code-block:: none
 
-   U-Boot 2024.01-rc5-00010-g51965baa36 (Dec 28 2023 - 13:15:53 +0800)milkv_duo
-
-   DRAM:  63.3 MiB
-   Core:  10 devices, 8 uclasses, devicetree: separate
-   Loading Environment from nowhere... OK
-   In:    serial@4140000
-   Out:   serial@4140000
-   Err:   serial@4140000
-   Net:   No ethernet found.
-   milkv_duo# cpu detail
-     0: cpu@0      rv64imafdc
-      ID = 0, freq = 0 Hz: L1 cache, MMU
-   milkv_duo#
+  U-Boot SPL 2027.01-rc3-00241-gb00c69bb0921 (Dec 01 2026 - 09:58:00 -0300)
+  Trying to boot from ROMAPI
+  SD/0x40000/0x200/0x200/0.SD/0x40000/0xd1e00/0xd1d21/0.
+
+  U-Boot 2027.01-rc3-00241-gb00c69bb0921 (Dec 01 2026 - 09:58:00 -0300)milkv_duo
+
+  DRAM:  64 MiB
+  Core:  24 devices, 16 uclasses, devicetree: separate
+  MMC:   mmc@4310000: 0
+  Loading Environment from nowhere... OK
+  In:    serial@4140000
+  Out:   serial@4140000
+  Err:   serial@4140000
+  Net:
+  Warning: ethernet@4070000 (eth0) using random MAC address - f6:18:bb:71:13:3b
+  eth0: ethernet@4070000
+  Hit any key to stop autoboot: 0
+  milkv_duo#

-- 
2.47.3

