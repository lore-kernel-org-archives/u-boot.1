Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E55C606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 14:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iHRdg7EW;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RsU1hNzv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 052B8810DA;
	Tue,  1 Dec 2026 14:26:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qnn70uYLd6RU; Tue,  1 Dec 2026 14:26:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E8642810D2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796135198;
	b=h55TQiUfzjkIBfqTogRyFv1h8yIv+EVW65B2y83pq6Oclo/OigtePDKl5FqYJOQYfND8
	 sjmhoD95mZLrU3IBkScmLOcbqJB6wrAE7qRe5NJ3+Py9RcekOhhUuaD6jJlJtRD0CGXaz
	 bk49XJICmjxnQaRYAbeB1XQ4YazstQhMZlx4M/b6JeLCTf+olGQXpkOfWe5OnBeKWdRcc
	 Rr3PBHt07suMh6M0vJebV7tzxU75ZW2ZY+eomeRxJMdAdvp2o7C7y8h9VN5Em+0fK0r58
	 Ia1wskDw+DKXhXkptylakaBXyk0TbQdG8AudcrJlwbhB9nsLpLUgqQBngZZJABl/uYg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796135198;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=Bi+Qr2eyTTqQfZ7P9fOHRx00rnjTtcjyl27x+A/MbSo=;
	b=lPNF16hANNl9s5skOyI66SB/HLfjeCOG66m/xuxuP3B2QO3F+qzyR06uDo/aW7BSYuiz
	 vv5bMwli4FYLSAZRlFZcuTfRVoq8SuVEgDt3nLpOmXDZdjaumXMHt+XWCUh+21KAHQMiZ
	 n9RVD/qlColvAGbNREIioWc53xt1uhlCu9Rn/NteGvH9Syw58u4c5PcDlbsiK1pg7ifKL
	 DkYgluQ//L7VIzlh21J+5blLeWHuLnp3+JJYDU/7ynrET7JxjV8RZ/rM88dSuqKKpJzfX
	 s8gnSm+HpRujddVhEBygfmxxBiBQDCLADaqCWiDxQy23Sco3Fc5XmVDvGg6xsT7fefg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RsU1hNzv;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796135198;
	bh=Bi+Qr2eyTTqQfZ7P9fOHRx00rnjTtcjyl27x+A/MbSo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iHRdg7EWQQH165rDkl9n3lUACJ37cCRvmM6xwyygmr5HIDBcC9hs7F57kAVF65/7d
	 NroCDEj7DjbrzIA8K3hafvWRQq0YSgo627qRukQDNRlt2gJgsYXN5SUYVOKKHRzmZ7
	 vpG+EhKhQoMAZV1UyzN3/2K+2Ryh+LvcH/wk6lwplsj+eOcc1OGJPdX434RsEAClU1
	 ovoSuvp0sEXEN1kD2HmbNwfRNrLr4AgoY2n7IajSVPO4CV4l29e+EjN/3E3o80lUEY
	 X3INSPEANw1SiEDQwXQqzS3PK85btWs4bi+8hWasz3ki0jWQvGWd/2Bz0mOTcTocLh
	 U6cViOPm3Wbqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E8642810D2;
	Tue,  1 Dec 2026 14:26:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 80580325
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:26:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 71D43810D2
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:26:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9twqYYn7GrHc for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 14:26:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1BA40810A3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::a31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::a31; helo=mail-vk1-xa31.google.com;
 envelope-from=hfranco@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=RsU1hNzv
Received: from mail-vk1-xa31.google.com (mail-vk1-xa31.google.com
 [IPv6:2607:f8b0:4864:20::a31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1BA40810A3
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:26:34 +0000 (UTC)
Received: by mail-vk1-xa31.google.com with SMTP id
 71dfb90a1353d-5eafaeb8684so3619932e0c.3
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 06:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796135194; x=1796739994;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Bi+Qr2eyTTqQfZ7P9fOHRx00rnjTtcjyl27x+A/MbSo=;
 b=RsU1hNzv0aN8xWRbSRqNTzNDHThZLYe3EmcwtySkH8JBOOPBM3TQRSrcURs7fhnjRg
 wmNkEsCOCQFcCuDNI1FnaFf1AD430Wgl/m89hFnWXOE2urIEmX0rETa3I6EGiNQ+keJZ
 OG3ymPiEHLjCsx3W20e6QMQNhw8InyWhSC3YMMNgaTy+9iFslHuqlGaV/RZmp169nDwk
 gTWDHvATg/8X99nNYM8RRDgiHbB6dlM2qKHAoADLAsrp7+eBRBTIY5MlSi6eg45zJD8U
 KWHKWHZF30f7OQO/lGD3vB2te/oG6jTqTO9HiibhEaLe90A107ox3MuZUCK2ksHkBN4m
 FMaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796135194; x=1796739994;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Bi+Qr2eyTTqQfZ7P9fOHRx00rnjTtcjyl27x+A/MbSo=;
 b=gCnM+MDnj+NSHMZPtsw/W8Ry0UCBl3sSnwm7fFI01VV1iQcmafwsSIIKmZtJP7mHVm
 q1c+gMe3J9xg+RY2vk9O9wh4LmzPD/S3wBP0g8afnknn4OtLZcUJxoVYmYNG9qb3ZWnS
 kHn3N0A48jsBBRt/8/K0ti/lowokMYyvMkdyD06DjahtmwV+eeqJFTA+HD9spplNu3Id
 QH6kEEJljNPRLpQMkBc+1d6BgXXqbalb5FQ3g0BKDqRkfPQPaYpzLtd8f3Of1mYe+/Nc
 XRB40NsCxAEQwYPp/Q3wcUzgDL83R9GyLrs22vRWJOBtqEJ5cFbk6XQrusmyLrF06WzA
 rtuQ==
X-Gm-Message-State: APuU4Z+ZrpvNMXjXNsKBPd+xloX7Nhdy2MINrWR1KHkeIp41s5XjLIUi
 C0t0Kamzlog9hB3iyZrPYF7DvnhePXdBS1vqzDcpv2AfTpmoqG7iUK2NzKU37ZNkuYs=
X-Gm-Gg: AZFdTZdoTsOwo2tOoL9ylxCyUfjFD1zjW6ln2mJLs+2mLX7V3aK/XBT7aR3hukf6Uii
 SgVBbyv7i6/Vh/Fs97thUB8SGZrs8VGxhWWpdCKpxl/Jmg2lc8VdXlkb+QplX1PbCv7PkMu6AwG
 PgDxa3hFU0eKbP+Qgb3z7IjwBGthcKNekkmWQbfVx5/F4cJVnYG4xhDiqhmR8SCJdfoDMte8PbQ
 P2MXL5KQxiuYxhdDm2b2MDFIVItDpRcHDtNWUnXrBhDfI9yVCaUSFibZqh2diilFIeKJIRI9Rrb
 rbtv2T6qcyKRVuIeux6sgUohYdR7lzeUol//ZfHoJxhQ5X2xVVI2z4L8TFNiZQiIYy7QScbdBZ+
 4XlrfUoocCl+pjGf+ytLr5FJr0FUm6jHL0xN6ye16YyYgOH0Ap7Gp6qwA9gguK9xu2SraQR6P+5
 351wW/8lU+klkWL8YQFlfkgs3BMOM46P5zOG2CO9MNc/4pklRof5R8NjcWGaiBz02WlJ5UK/foh
 60HpdxYZzlzgLaNzy1pFkaT+y5+qU6O7+mQG1uUo0GRr5TNvcHvjcOVjuYNP/oK4B9lu3Ed2QA6
 GSN0klitRGW3ItW14eeH4SFJJh0OsjMIx/ubBhIGSW3nwlQYfsBF2YTLTaYflhiPhs5oi2Ps3hE
 iDf2By28bPls=
X-Received: by 2002:a05:6122:208e:b0:5da:a74:d6a4 with SMTP id
 71dfb90a1353d-5ee8af2581fmr24462231e0c.15.1796135193620; 
 Tue, 01 Dec 2026 06:26:33 -0800 (PST)
Received: from [127.0.1.1] ([2804:14c:4c5:8bf0:2981:b589:f3d:704d])
 by smtp.gmail.com with ESMTPSA id
 71dfb90a1353d-5ee91a4e0cfsm36130359e0c.13.2026.12.01.06.26.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:26:33 -0800 (PST)
From: Hiago De Franco <hfranco@baylibre.com>
Date: Tue, 01 Dec 2026 11:25:45 -0300
Subject: [PATCH v2 5/9] board: sophgo: milkv_duo: add SPL support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-milkv-duo-spl-v2-5-23f9131f7b73@baylibre.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Wire up SPL for the Milk-V Duo so it no longer depends on the vendor
FSBL.

The SPL uses the BootROM ROMAPI to load the FIT image with OpenSBI,
U-Boot and the device tree, from offset 0x40000 of fip.bin.

The BootROM loads the SPL into the 100 KiB VC SRAM at 0x3bc00000 and
jumps past the 32-byte BL2 header, so SPL_TEXT_BASE is 0x3bc00020.
SPL_MAX_SIZE (0x13fe0) is exactly SPL_BSS_START_ADDR (0x3bc14000) minus
SPL_TEXT_BASE, so the SPL image cannot grow into its own BSS.
SPL_BSS_MAX_SIZE (0x1000) caps that 4 KiB BSS, ending at 0x3bc15000, and
SPL_STACK (0x3bc19000) is the end of the SRAM, leaving 16 KiB below it
for the stack, the pre-relocation malloc_f pool (SPL_SYS_MALLOC_F_LEN, 8
KiB) and the global data, as the generic SPL board_init_f flow expects.

In DRAM, SPL_OPENSBI_LOAD_ADDR (0x80000000) is the base of RAM: the
fixed link address OpenSBI's "generic" platform uses for fw_dynamic, and
the load address given to it in the FIT. SPL_CUSTOM_SYS_MALLOC_ADDR
(0x81000000) moves the SPL heap into DRAM once it is up, 16 MiB in,
clear of SYS_LOAD_ADDR (0x80080000), U-Boot's default load address, and
of TEXT_BASE (0x80200000).

SPL_SMP is disabled, as only one hart is brought up. The UART clock is
provided through CFG_SYS_NS16550_CLK, since the 8250 devicetree binding
does not allow clocks and clock-frequency to coexist, and the default
OpenSBI scratch options are kept so that the boot banner stays disabled.

Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
---
 arch/riscv/dts/cv1800b-milkv-duo-u-boot.dtsi  | 85 +++++++++++++++++++++++++++
 arch/riscv/include/asm/arch-cv1800b/rom_api.h | 36 ++++++++++++
 board/sophgo/milkv_duo/Kconfig                |  5 ++
 board/sophgo/milkv_duo/MAINTAINERS            |  2 +
 board/sophgo/milkv_duo/Makefile               |  1 +
 board/sophgo/milkv_duo/spl.c                  | 75 +++++++++++++++++++++++
 configs/milkv_duo_defconfig                   | 17 ++++++
 include/configs/milkv_duo.h                   |  2 +
 8 files changed, 223 insertions(+)

diff --git a/arch/riscv/dts/cv1800b-milkv-duo-u-boot.dtsi b/arch/riscv/dts/cv1800b-milkv-duo-u-boot.dtsi
index 3a1d01e894079129a811f59a02d9c12aac72b861..a9d45a476f8f5344cdc70f6afe6c3fb010a9a11e 100644
--- a/arch/riscv/dts/cv1800b-milkv-duo-u-boot.dtsi
+++ b/arch/riscv/dts/cv1800b-milkv-duo-u-boot.dtsi
@@ -5,6 +5,73 @@
  * Copyright (C) 2026 Zhuxu Ran <zhuxu_ran@zohomail.com>
  */
 
+#include <config.h>
+
+/ {
+	binman {
+		filename = "fip.bin";
+
+		sophgo-cv18xx-fip {
+			u-boot-spl {
+			};
+		};
+
+		fit {
+			/* Keep in sync with CV18XX_ITB_OFFSET in spl.c */
+			offset = <0x40000>;
+			description = "OpenSBI and S-mode U-Boot";
+			#address-cells = <2>;
+			fit,fdt-list = "of-list";
+
+			images {
+				opensbi {
+					description = "OpenSBI fw_dynamic Firmware";
+					type = "firmware";
+					os = "opensbi";
+					arch = "riscv";
+					load = /bits/ 64 <CONFIG_SPL_OPENSBI_LOAD_ADDR>;
+					entry = /bits/ 64 <CONFIG_SPL_OPENSBI_LOAD_ADDR>;
+
+					opensbi {
+						filename = "fw_dynamic.bin";
+						missing-msg = "opensbi";
+					};
+				};
+
+				uboot {
+					description = "U-Boot";
+					type = "standalone";
+					os = "U-Boot";
+					arch = "riscv";
+					compression = "none";
+					load = /bits/ 64 <CONFIG_TEXT_BASE>;
+
+					u-boot-nodtb {
+					};
+				};
+
+				@fdt-SEQ {
+					fit,operation = "gen-fdt-nodes";
+					description = "NAME";
+					type = "flat_dt";
+					compression = "none";
+				};
+			};
+
+			configurations {
+				default = "@conf-DEFAULT-SEQ";
+
+				@conf-SEQ {
+					description = "NAME";
+					fdt = "fdt-SEQ";
+					firmware = "opensbi";
+					loadables = "uboot";
+				};
+			};
+		};
+	};
+};
+
 /*
  * The Ethernet signals are routed to the RJ45 connector on the optional
  * IO Board. Keep Ethernet available in U-Boot when the IO Board is attached.
@@ -14,6 +81,12 @@
 };
 
 &{/soc} {
+	memory-controller@8000000 {
+		compatible = "sophgo,cv1800b-ddr";
+		reg = <0x08000000 0x12000>;
+		bootph-pre-ram;
+	};
+
 	spif: spi@10000000 {
 		compatible = "sophgo,cv1800b-spif";
 		reg = <0x10000000 0x10000000>;
@@ -33,3 +106,15 @@
 		};
 	};
 };
+
+&cpus {
+	bootph-pre-ram;
+};
+
+&cpu0 {
+	bootph-pre-ram;
+};
+
+&uart0 {
+	bootph-pre-ram;
+};
diff --git a/arch/riscv/include/asm/arch-cv1800b/rom_api.h b/arch/riscv/include/asm/arch-cv1800b/rom_api.h
new file mode 100644
index 0000000000000000000000000000000000000000..fe4c55321dee2b9c1028700d0d75b7e9797dcc14
--- /dev/null
+++ b/arch/riscv/include/asm/arch-cv1800b/rom_api.h
@@ -0,0 +1,36 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * Copyright (c) 2026, Hiago De Franco <hfranco@baylibre.com>
+ */
+
+#ifndef __ASM_ARCH_CV1800B_ROM_API_H
+#define __ASM_ARCH_CV1800B_ROM_API_H
+
+#include <linux/types.h>
+
+#define CV1800B_ROM_API_BASE		0x04400000
+#define CV1800B_ROM_API_LOAD_IMAGE	(CV1800B_ROM_API_BASE + 0x60)
+#define CV1800B_ROM_API_GET_RETRIES	(CV1800B_ROM_API_BASE + 0xc0)
+
+/*
+ * Read @size bytes at @offset of the boot image from the boot device the
+ * BootROM booted from. Returns a negative value on failure.
+ */
+static inline int rom_api_load_image(void *buf, u32 offset, size_t size,
+				     int retry)
+{
+	int (*load_image)(void *buf, u32 offset, size_t size, int retry) =
+		(void *)CV1800B_ROM_API_LOAD_IMAGE;
+
+	return load_image(buf, offset, size, retry);
+}
+
+/* Number of retries the BootROM allows for the current boot device */
+static inline int rom_api_get_number_of_retries(void)
+{
+	int (*get_retries)(void) = (void *)CV1800B_ROM_API_GET_RETRIES;
+
+	return get_retries();
+}
+
+#endif /* __ASM_ARCH_CV1800B_ROM_API_H */
diff --git a/board/sophgo/milkv_duo/Kconfig b/board/sophgo/milkv_duo/Kconfig
index 040a7487f1bdc13be3d12440acd57b00924b70d1..b2727355589d7f67e3cd85219e619526f5ea427e 100644
--- a/board/sophgo/milkv_duo/Kconfig
+++ b/board/sophgo/milkv_duo/Kconfig
@@ -24,5 +24,10 @@ config ENV_SECT_SIZE
 config BOARD_SPECIFIC_OPTIONS
 	def_bool y
 	select SOPHGO_CV1800B
+	select BINMAN if SPL
+	select RAM if SPL
+	select SPL_LOAD_BLOCK if SPL
+	select SPL_RAM if SPL
+	select SPL_SOPHGO_CV180X_DDR if SPL
 
 endif
diff --git a/board/sophgo/milkv_duo/MAINTAINERS b/board/sophgo/milkv_duo/MAINTAINERS
index 05c6f70ff82d50e1f5ccbfe203828fa5b5feeec8..a384a0e618611b26e1bb41768cad113801ed14d8 100644
--- a/board/sophgo/milkv_duo/MAINTAINERS
+++ b/board/sophgo/milkv_duo/MAINTAINERS
@@ -1,7 +1,9 @@
 Milk-V Duo
 M:	Kongyang Liu <seashell11234455@gmail.com>
 S:	Maintained
+F:	arch/riscv/cpu/cv1800b/spl.c
 F:	arch/riscv/dts/cv1800b-milkv-duo-u-boot.dtsi
+F:	arch/riscv/include/asm/arch-cv1800b/rom_api.h
 F:	board/sophgo/common/
 F:	board/sophgo/milkv_duo/
 F:	configs/milkv_duo_defconfig
diff --git a/board/sophgo/milkv_duo/Makefile b/board/sophgo/milkv_duo/Makefile
index aa321d15687c734ec507b0e7f396e87ca75cf26e..6671631a7ba39180ebd7409079be48b0f8b34a52 100644
--- a/board/sophgo/milkv_duo/Makefile
+++ b/board/sophgo/milkv_duo/Makefile
@@ -4,3 +4,4 @@
 
 obj-y += board.o
 obj-$(CONFIG_NET_LEGACY) += ../common/ethernet.o
+obj-$(CONFIG_XPL_BUILD) += spl.o
diff --git a/board/sophgo/milkv_duo/spl.c b/board/sophgo/milkv_duo/spl.c
new file mode 100644
index 0000000000000000000000000000000000000000..2423c5d41d692ebc0bc47ed279d9383ba024c0f6
--- /dev/null
+++ b/board/sophgo/milkv_duo/spl.c
@@ -0,0 +1,75 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (c) 2026, Hiago De Franco <hfranco@baylibre.com>
+ */
+
+#include <asm/arch/rom_api.h>
+#include <asm/system.h>
+#include <dm.h>
+#include <hang.h>
+#include <spl.h>
+#include <spl_load.h>
+#include <vsprintf.h>
+
+/*
+ * Offset of the FIT image in fip.bin, keep in sync with the fit node in
+ * cv1800b-milkv-duo-u-boot.dtsi
+ */
+#define CV18XX_ITB_OFFSET		0x40000
+
+u32 spl_boot_device(void)
+{
+	return BOOT_DEVICE_BOARD;
+}
+
+static ulong cv18xx_rom_read(struct spl_load_info *load, ulong off,
+			     ulong count, void *buf)
+{
+	int retries = rom_api_get_number_of_retries();
+	int i;
+
+	/* The BootROM reports no retries for some boot devices */
+	if (retries < 1)
+		retries = 1;
+
+	for (i = 0; i < retries; i++)
+		if (rom_api_load_image(buf, CV18XX_ITB_OFFSET + off, count, i) >= 0)
+			return count;
+
+	return 0;
+}
+
+static int cv18xx_spl_romapi_load(struct spl_image_info *spl_image,
+				  struct spl_boot_device *bootdev)
+{
+	struct spl_load_info load;
+
+	spl_load_init(&load, cv18xx_rom_read, NULL, 512);
+
+	return spl_load(spl_image, bootdev, &load, 0, 0);
+}
+
+SPL_LOAD_IMAGE_METHOD("ROMAPI", 0, BOOT_DEVICE_BOARD, cv18xx_spl_romapi_load);
+
+void board_init_f(ulong dummy)
+{
+	struct udevice *dev;
+	int ret;
+
+	ret = spl_early_init();
+	if (ret)
+		hang();
+
+	preloader_console_init();
+
+	/* Probe the CPU so that the RISC-V timer is available */
+	ret = uclass_get_device(UCLASS_CPU, 0, &dev);
+	if (ret)
+		panic("Failed to probe the CPU: %d\n", ret);
+
+	riscv_cpu_setup();
+
+	ret = uclass_get_device(UCLASS_RAM, 0, &dev);
+	if (ret)
+		panic("DRAM init failed: %d\n", ret);
+}
diff --git a/configs/milkv_duo_defconfig b/configs/milkv_duo_defconfig
index 0dfc233fa946d79fb69f11774e3f745d0f35baa7..6bad2dba6c07fa99f2823fd071f59796cf84cf72 100644
--- a/configs/milkv_duo_defconfig
+++ b/configs/milkv_duo_defconfig
@@ -5,16 +5,32 @@ CONFIG_NR_DRAM_BANKS=1
 CONFIG_HAS_CUSTOM_SYS_INIT_SP_ADDR=y
 CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x82300000
 CONFIG_DEFAULT_DEVICE_TREE="sophgo/cv1800b-milkv-duo"
+CONFIG_SPL_SYS_MALLOC_F_LEN=0x2000
+CONFIG_SPL_STACK=0x3bc19000
+CONFIG_SPL_TEXT_BASE=0x3bc00020
+CONFIG_SPL_BSS_START_ADDR=0x3bc14000
+CONFIG_SPL_BSS_MAX_SIZE=0x1000
 CONFIG_SYS_LOAD_ADDR=0x80080000
+CONFIG_SPL=y
 CONFIG_IDENT_STRING="milkv_duo"
 CONFIG_TARGET_MILKV_DUO=y
+CONFIG_SPL_OPENSBI_LOAD_ADDR=0x80000000
 CONFIG_ARCH_RV64I=y
 CONFIG_RISCV_SMODE=y
+# CONFIG_SPL_SMP is not set
 CONFIG_STACK_SIZE=0x100000
 CONFIG_FIT=y
+CONFIG_SPL_LOAD_FIT=y
 CONFIG_BOOTSTD_DEFAULTS=y
 CONFIG_SYS_CBSIZE=512
 CONFIG_SYS_PBSIZE=544
+CONFIG_SPL_MAX_SIZE=0x13fe0
+# CONFIG_SPL_SHARES_INIT_SP_ADDR is not set
+CONFIG_SPL_HAVE_INIT_STACK=y
+CONFIG_SPL_SYS_MALLOC=y
+CONFIG_SPL_HAS_CUSTOM_MALLOC_START=y
+CONFIG_SPL_CUSTOM_SYS_MALLOC_ADDR=0x81000000
+CONFIG_SPL_OPENSBI=y
 CONFIG_SYS_PROMPT="milkv_duo# "
 CONFIG_CMD_MMC=y
 CONFIG_CMD_POWEROFF=y
@@ -35,6 +51,7 @@ CONFIG_SPI_FLASH_MACRONIX=y
 CONFIG_ETH_DESIGNWARE=y
 CONFIG_DM_RTC=y
 CONFIG_RTC_CV1800B=y
+# CONFIG_RAM_SIFIVE is not set
 CONFIG_SYS_NS16550=y
 CONFIG_SYS_NS16550_MEM32=y
 CONFIG_SPI=y
diff --git a/include/configs/milkv_duo.h b/include/configs/milkv_duo.h
index 0b4109dc1f7a01bdc1989a181d73de7e9d7ef7e1..dc457ded08d4acaea547b88fcc9ea698fe0327e6 100644
--- a/include/configs/milkv_duo.h
+++ b/include/configs/milkv_duo.h
@@ -9,4 +9,6 @@
 
 #define CFG_SYS_SDRAM_BASE         0x80000000
 
+#define CFG_SYS_NS16550_CLK        25000000
+
 #endif /* __CONFIG_H */

-- 
2.47.3

