Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22BED606A322
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 15:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ApbxLhYj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ejt8U+AD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D7BE981FA0;
	Sat,  5 Dec 2026 15:58:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lMFWFGr7K9Vx; Sat,  5 Dec 2026 15:58:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E26A281F5D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796486331;
	b=qtnfyh8ItXm1Xb+nxC5Dkb5+UagsBAwOm+77s1sf+TJvJf0e91bBwpUUTnIp1Fbjo/2n
	 Q+vbSAD3eoswHTvbq+oVHcsm3yu2Qe6J53ssvE33to37tD0axChyMRiXKqA/LAPdQYM5S
	 4UydlGx9/82QqRcNVOja7TTRMepoEV81u/uizmCEsLEQhi9gJC1U7fY4qTmSWXOeIr3jx
	 f/RbJi3/i7V5L61ewkHiU54EgE7gSWAgS2FLOwvRd4vEbqIAygDAgatkb4eVmzCpTNeDg
	 sgH6roYwn/f45+bGsnvPJJ0KVQCLfHMVlrUhTDiKod78r4ELRmuZPDyxJjOcFPl+Epw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486331;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=iqlZnAsb4TD0LDNN6km/s3VkQHlLH0Af57q5nZzUIOk=;
	b=im2K+943M0G2Oo8Jrgrv9uJJ32bO8D7hpwNnzp/c8kXMzvY2e8nacMBH7VT/QB0O7Vr/
	 /CohhpKExqBy0iQUZrBZW2rix1mQYTU2Bh0f69mrxxjPEBwUAY+tWwDbW7+a77sgQy5wt
	 9fSxKCf4+EKzERHLIhKpq/MgX3SatG91X9TuaoCNrQkNBKbDQEYpeSQIp5uuABQUgN2L1
	 1i1g5JVHwDjUBRMXCOsWY7TYpsj6ej5TfH8ReCehHZdso4GUpqBxDmxTMs9ouJQzIO/Ty
	 MBgU+jVIEwGAVbirc265QQ/EAQP0n79iEI3wXHEALW3ckUlI7uuL3SJPEhGqh9jNuoA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796486331;
	bh=iqlZnAsb4TD0LDNN6km/s3VkQHlLH0Af57q5nZzUIOk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ApbxLhYjQN21iKDg9YteBd6qNpojZjF0UVs0tZJalRiB6nvqwHfyZY0dbig2ZRYZs
	 8CJe+qPlRhfNRYgpVAPe/BzDptH23eX9w9l4LE3YICBmwA0hdAdUjoqbpvK6WsGt5F
	 FSZBV8XXwgnN56xNSOynMWzL+A0iFrzFXy2kZKNsRE3mXEZpAPrlU90nx/5SKr66Qs
	 DsPDLkiVEMObiwvQNHLOG6hV6G+P/YDYJuT9RwpTSPEAssU/Ly1/QhsiQ4TO6XbRx5
	 /4oOoPk7Z6a01D5OR6eK0NvDQrT+c56fYoYpvckJKKDqqKDUM6ReifP7XncmDAY91o
	 ZP7F482ZP7ZCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E26A281F5D;
	Sat,  5 Dec 2026 15:58:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A4DDB36A
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8AF6660642
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lUQe1N2y2nZf for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 10:15:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 97EA360635
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=effeffe99@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Ejt8U+AD
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 97EA360635
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:47 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4a2153c8525so12164375e9.3
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 02:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796465746; x=1797070546;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iqlZnAsb4TD0LDNN6km/s3VkQHlLH0Af57q5nZzUIOk=;
 b=Ejt8U+ADjPBYWNZqnP/3hNbymNk0vaXPCI5ymDH4612v0OGfyg5+SiKsHh1uTwdWkt
 tGG/SDSM3XGfVmFFaGn71FxHCEEzCl3GTbLrBT27zpIJ6+qsSoj75jMl6CtnZa7L1kza
 2YOj5U+/VWeg7xR8Yo8T0NtFnbiON0iB468rGgmHgXLbrfLcWLKtPdAoldr9BrN23rUX
 /fiUMwOewJLWXGBhL30pzhBR17dZobxKbWdEuG69/uFZoZh1dTc8r57aTCcka0XQ8SBj
 m6v6sB3aKu5jFFNFEHATAOpERgXOdVdhwSYELWv6xUxd3C38o1Ynvr7YdR2u0EGKrOSB
 CwlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796465746; x=1797070546;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iqlZnAsb4TD0LDNN6km/s3VkQHlLH0Af57q5nZzUIOk=;
 b=vrUrs7cV1dy0036IjI9vQ4PlWdWo3Nr9ponyM3W3ctjgtfcp9KqRScVmQgfCp9m3iu
 fKftBv7LsYmtRQgeSHjdknZT26+aV04CdZGD4If1d+RxJ2FUnOdpE+CZDCHuQz1qsl6H
 pW97qsKnfHu1e8GvDGEJlTsEJGSU//UoSKORHYNQLjEKz4WrCSads2BNWSmwbYBzu9Pb
 dJlQ01azLk/Wrb233L7P3P6dXSEwgMiE0TjgNwuDsiEzWrKD8QALXwC6t7KY7VCIAQRW
 TocAi3wDIiXkdRNpUK4B4x5eg7cWexdXvZquzl9q7AMpsc87wNcMN5iNz4vdoHGcIAyr
 L5zw==
X-Gm-Message-State: APuU4Z+MavRHe0WDI07+mlBNYsPSKKD3fAJi62Xi85utH8E4X5UHh8eR
 CL7hlFpF/qlN7k+DnlFBuEYOXnwvA57tMlz6AamYmoujGLXBgz+rivd8
X-Gm-Gg: AZFdTZf8UkB+VNtzsOAUW93ILKdGyqiu50tu+S/soSKMHWrUzrIYwu6Cotu3TrAN/j9
 nZwYVoP7I8dNaFLocbxy98b1zKWVegwbMzmxk+euKNswuUCZTtTWRRBmnizw+XmkuoV1uPrhMSz
 +JvdR4VC/UaZQpmqs2Nyk+A0dGzGlUL0RGi9ul9wdmwF+l2xUrkD/udRjOCaTm1nVq0XdLWKIve
 CDQHSh/a6Dj69imRCJjjoXx1f7KsmEje/EMEp271j2hpchGUhOz7ADhHPEFsxiWv0HszKoR7Mfd
 DDKt+iSRo9DNWgWnwKrSZ0x9EFtaigbPqrSsZ+lpc0Zf/LXssHdn1OQGBxj6fdKNvUmnDa8CFUm
 sj7RoE5XThuN33kvSirLaMDOCiGRPSuGLdWrFF4Rf6bGzZWsYZj7j3E68ZA9Ir7lCGDZOYxcyxw
 T96x32f103CdKAdKco0jZcsjbjaVLe6w1386Gl7fotMz34R23nQzdzw6boYVuKL5poftybgX2+q
 N8BaruEbDSbOKjEIHFr3wmnD3xdgCq09qB1XvSS11Q4KMcgwb0ANt+FcKvagDpLpF+gPQ+WzWxV
 Adv84AnVyv/vWGLldNKRG7TnrbUfQf+LLhcVExni02hBiOxr4KH2sA6SYjo=
X-Received: by 2002:a05:600c:354b:b0:4bb:b6a5:3747 with SMTP id
 5b1f17b1804b1-4bbeb8d48dcmr85525145e9.18.1796465745949; 
 Sat, 05 Dec 2026 02:15:45 -0800 (PST)
Received: from [127.0.0.1] ([2001:470:18d9::108])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174452809sm10865023f8f.53.2026.12.05.02.15.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 02:15:44 -0800 (PST)
From: Filippo Falezza <effeffe99@gmail.com>
Date: Sat, 05 Dec 2026 10:14:45 +0000
Subject: [PATCH 10/11] configs: CHIP: Enable raw NAND and UBI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-chip-nand-v1-10-6d7d588365af@gmail.com>
References: <20261205-chip-nand-v1-0-6d7d588365af@gmail.com>
In-Reply-To: <20261205-chip-nand-v1-0-6d7d588365af@gmail.com>
To: u-boot@lists.u-boot-project.org, 
 Guillaume La Roque <glaroque@baylibre.com>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Daniel Golle <daniel@makrotopia.org>, Michal Simek <michal.simek@amd.com>, 
 Ralph Siemsen <ralph.siemsen@linaro.org>, 
 Padmarao Begari <padmarao.begari@amd.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Johan Jonker <jbx6244@gmail.com>, 
 Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Julien Masson <jmasson@baylibre.com>, Carlo Caione <ccaione@baylibre.com>, 
 Hans de Goede <hansg@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paul Kocialkowski <contact@paulk.fr>, Filippo Falezza <effeffe99@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796465690; l=3335;
 i=effeffe99@gmail.com; s=20261022; h=from:subject:message-id;
 bh=Zj6tzcdvPtvuVEcYqrvWvbK2AxiIqZTiJoI3TcCT2Yg=;
 b=ouLjWecC6LsmbsIX1gYlaDqkaCeXEYZvEEz21P7OWrf2ffDGGpI+TCz+fJAT3p1XR/USyCuwr
 AhXz3y6+HPcCiwoPZPHPxKERRkxsn4HYfDDkl3XjlFgVCevdqL/aZ60
X-Developer-Key: i=effeffe99@gmail.com; a=ed25519;
 pk=7PPwl4QILojrh+ATB5QOpvXVmmoxaxyLQhrLRLWEL0I=
X-Mailman-Approved-At: Sat, 05 Dec 2026 15:58:29 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With the NAND controller in the device tree, enable the MTD and raw
NAND stack on the NextThing Co. CHIP: MTD, DM_MTD (the sunxi driver
binds as a UCLASS_MTD device) and MTD_RAW_NAND. On sun5i this enables
NAND_SUNXI, which brings in the 'nand' command and the SPL NAND loader
(U-Boot proper at 0x800000), so the board can boot from its NAND
without FEL.

Set the NAND geometry: 16 KiB pages, 1664-byte OOB, 4 MiB erase
blocks. scripts/Makefile.xpl passes these to sunxi-spl-image-builder
to produce spl/sunxi-spl-with-ecc.bin, the SPL in the BootROM's
format for this NAND. Enable ONFI detection, which the Toshiba
TC58TEG5DCLTA00 needs to be recognized at all.

Set SYS_NAND_MAX_ECCPOS to 1664, as CHIP_pro_defconfig and
Nintendo_NES_Classic_Edition_defconfig do: with 16 KiB pages and
56-bit ECC per 1 KiB the ECC layout has 1568 ECC bytes, more than the
default 680 entries of eccpos[].

Enable the 'mtd' and 'mtdparts' commands with NextThing Co.'s
partition layout: spl, spl-backup, uboot and env (4 MiB each), then
UBI. The UBI partition is read in SLC mode ("slc" suffix), as Linux
uses it with "slc-mode" in its device tree: UBI is only safe on MLC
NAND when each pair of pages holds a single page of data. UBI and
UBIFS support come with CMD_UBI's default, so U-Boot can load the
kernel and device tree from a UBIFS on that partition. The
environment stays in ENV_IS_NOWHERE.

Disable VIDEO_HDMI, which defaults to y on sun5i: the R8 has no HDMI
controller (only the A10s has one). With it, U-Boot waited for a hot
plug signal and tried to read EDID from hardware that isn't there,
printing "DDC: timeout reading EDID" three times and losing more than
a second at every boot, before falling back to the composite output,
which stays the video console.

Signed-off-by: Filippo Falezza <effeffe99@gmail.com>
---
Hello there,

tested on a CHIP with the Hynix NAND, booting Arch Linux ARM from
NAND on its own: BootROM, SPL and U-Boot from NAND, then the kernel
and DTB from a UBIFS that Linux wrote in SLC mode. It also worked
with the plain MLC layout ("-(UBI)" without the suffix), which I keep
as a local option.
---
 configs/CHIP_defconfig | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/configs/CHIP_defconfig b/configs/CHIP_defconfig
index 70d2cfa563d..44f77ab088b 100644
--- a/configs/CHIP_defconfig
+++ b/configs/CHIP_defconfig
@@ -4,15 +4,28 @@ CONFIG_DEFAULT_DEVICE_TREE="allwinner/sun5i-r8-chip"
 CONFIG_SPL=y
 CONFIG_MACH_SUN5I=y
 CONFIG_DRAM_TIMINGS_DDR3_800E_1066G_1333J=y
+# CONFIG_VIDEO_HDMI is not set
 CONFIG_VIDEO_COMPOSITE=y
 CONFIG_CHIP_DIP_SCAN=y
 CONFIG_SPL_I2C=y
 CONFIG_CMD_DFU=y
+CONFIG_CMD_MTD=y
+CONFIG_CMD_MTDPARTS=y
+CONFIG_MTDIDS_DEFAULT="nand0=sunxi-nand.0"
+CONFIG_MTDPARTS_DEFAULT="mtdparts=sunxi-nand.0:4m(spl),4m(spl-backup),4m(uboot),4m(env),-(UBI)slc"
 CONFIG_DFU_RAM=y
 CONFIG_SYS_I2C_MVTWSI=y
 CONFIG_SYS_I2C_SLAVE=0x7f
 CONFIG_SYS_I2C_SPEED=400000
 # CONFIG_MMC is not set
+CONFIG_MTD=y
+CONFIG_DM_MTD=y
+CONFIG_MTD_RAW_NAND=y
+CONFIG_SYS_NAND_BLOCK_SIZE=0x400000
+CONFIG_SYS_NAND_ONFI_DETECTION=y
+CONFIG_SYS_NAND_PAGE_SIZE=0x4000
+CONFIG_SYS_NAND_OOBSIZE=0x680
+CONFIG_SYS_NAND_MAX_ECCPOS=1664
 CONFIG_AXP_ALDO3_VOLT=3300
 CONFIG_AXP_ALDO4_VOLT=3300
 CONFIG_CONS_INDEX=2

-- 
2.56.1

