Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D956606A330
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 13:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=A/Ezux1Z;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=MFeAelAz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F1006811B5;
	Wed,  2 Dec 2026 13:30:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zQyG-0nHETPh; Wed,  2 Dec 2026 13:30:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BF7F981104
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796218258;
	b=ErwMU8LG1HDMgTFX7TXnyy9JTNUrEKywaFcG44XQYopU8mppMBfvApoFsmKQcOyYdkmH
	 hGbBlTsJ6MWe5EDQ9XJXQ0dtOtxW+bFxji0MXhlqCGGCiZ57Py5gJFSaVhgaEj3lR+rKt
	 n8uWhsK1PBfdZ3H44iJOHpMHsg54H4SWg9DW9s52z7FFaB2IOhPkfJTV3vwQo988WTMTD
	 7kqaqXkSqvEoxlcPh782OFmr+buRfR5xKFItrW7Xr1ENW3mNePnaMGYSMabnuM/WqcfXQ
	 PicYGWcznPU/tjKCPmJPwkmuyklVXLTnDao2CmzYcF0yQvV8fID/unt5vkWU+Xwpdnw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796218258;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To:Feedback-ID:X-Zoho-CM-AccountID:X-ZohoMailClient:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=EVlE5fsJ66nm9qqZ5sqvFKbpFeho9ylvmilYIWe+6bk=;
	b=ULj8sPzKjU5LAFSp+0jrBMDwBKOtdQk+XunujQ719U/5PgmaqW/bORzAMHLEU6JDYgcQ
	 qiFcf7KNLKvWLmuYn8uh4LmL75xZQv+sTlgFkiROYYn7rwuV9n89YR2gyONBt218a5FQD
	 a8VOaBc2zWG8VQc5rcvukhTGYMJWDIagPuwdSDv0KrtDCSbsQ0oF4PimNtylV0bNqPZA6
	 L9OS7ddNjl5sdlSspBARabrVHMB7EQIjw4Uw8ytdu3olCzvkwjupaITo9/WaOYC6N0Rwo
	 +9slwaKxq6PVgBxFetbLqOdhMGumcXU4GmNLQNnoyJTefM9L025+gyTXup4r6rnr8MQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=zohomail.com;
	dkim=pass header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=MFeAelAz;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796218258;
	bh=EVlE5fsJ66nm9qqZ5sqvFKbpFeho9ylvmilYIWe+6bk=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=A/Ezux1Za4T1nDewtZw1RL1z2DPOlsAXI2kjqWFANg/BQiRmdLP33eVSnCNBEtFPm
	 MtbEVM402AgIq8n6XX26CKOeoBVBlB0VH90+Hjl8j+44U9KP+53g1gxJ+PKWmUrOU/
	 ArRsRdpiNLB+BerHf+O5ygqoo0/eLv9dRnD4o5Pd4Dki/+erPG9a+iCux7+zo4jKQA
	 H9td0Ouce+ttbFJ2S3doxfiBB2LazYek8deN3HG1GENCYq/zW6o4y+DmhC1mZUCJFI
	 YMGNHUL5pbtho9NJBewCS2poU7guVqk/11urukfAB70juUWgFKbd5jwCcax4q6XdfT
	 H+jgI9zsH3v0A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BF7F981104;
	Wed,  2 Dec 2026 13:30:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6D271158
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 13:08:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5E9BF808D2
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 13:08:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oIhtWrDq9z4k for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 13:08:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3B5EB808C9
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.95
X-Greylist: delayed 2709 seconds by postgrey-1.37 at util1.osuosl.org;
 Wed, 02 Dec 2026 13:08:27 UTC
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=zohomail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256
 header.s=zm2022 header.b=MFeAelAz
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.95;
 helo=sender6-pp-o95.zoho.com; envelope-from=zhuxu_ran@zohomail.com;
 receiver=<UNKNOWN> 
Received: from sender6-pp-o95.zoho.com (sender6-pp-o95.zoho.com
 [165.173.180.95])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3B5EB808C9
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 13:08:26 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=MFeAelAzXz3vojZf8KzodiKUUhCFuk/qbLfF9nkmjVzJ0zzMFHJBQ8Y9Ik4EJSjwo+OTXP5w8cjnCdJZtjBre/o4SmT4f8XbxHW04RzVmOb/qDnt6Wtu/qxIWYOr66DcJDUOe62hXHwAtzjIwk/5SEXya2CDR7tXjkA+sJVOUh4=;
 c=relaxed/relaxed; s=zm2022; d=zohomail.com; v=1;
 bh=EVlE5fsJ66nm9qqZ5sqvFKbpFeho9ylvmilYIWe+6bk=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796214169743426.57292313465643; 
 Wed, 2 Dec 2026 04:22:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 20:22:36 +0800
Message-Id: <DNA8RZQ0M8D8.3PMS7PJLOEQW8@zohomail.com>
Cc: "Tom Rini" <trini@konsulko.com>, "Leo Liang" <leo.liang@sifive.com>,
 "Tim Ouyang" <tim609@andestech.com>, "Kongyang Liu"
 <seashell11234455@gmail.com>, "Simon Glass" <sjg@chromium.org>, "Alper Nebi
 Yasak" <alpernebiyasak@gmail.com>, "Lukasz Majewski" <lukma@nabladev.com>,
 "Zhuxu Ran" <zhuxu_ran@zohomail.com>, "Andrei Lalaev"
 <andrey.lalaev@gmail.com>, =?utf-8?q?Jo=C3=A3o_Paulo_Gon=C3=A7alves?=
 <jpaulo.silvagoncalves@gmail.com>
Subject: Re: [PATCH v2 0/9] riscv: sophgo: add SPL support for the Milk-V Duo
From: "Zhuxu Ran" <zhuxu_ran@zohomail.com>
To: "Hiago De Franco" <hfranco@baylibre.com>,
 <u-boot@lists.u-boot-project.org>, "Yao Zi" <me@ziyao.cc>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261201-milkv-duo-spl-v2-0-23f9131f7b73@baylibre.com>
In-Reply-To: <20261201-milkv-duo-spl-v2-0-23f9131f7b73@baylibre.com>
Feedback-ID: zu08011227b48c097e0068d27b2f35943c0000aa981671b85f930157dde0053cb001548627401c2b378149cd:ZohoMail
X-Zoho-CM-AccountID: 475a6e82b6074d1cdb8624e432e1257a5f0812bb6089f487c4846d9f660201e2
X-ZohoMailClient: External
X-Mailman-Approved-At: Wed, 02 Dec 2026 13:30:51 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hiago,

On Tue Dec 1, 2026 at 10:25 PM CST, Hiago De Franco wrote:
> This series adds SPL support for the Milk-V Duo (Sophgo CV1800B, 64 MiB
> DDR2), so the board no longer needs the vendor FSBL to bring up DDR,
> configure the PLLs and hand off to OpenSBI and U-Boot proper.
>
> Currently this board only builds a bare u-boot.bin that depends on the
> vendor FSBL (and the vendor fiptool) to do all of the early hardware
> bring-up before U-Boot starts. With this series:
>
> - The SPL is loaded directly by the BootROM from fip.bin, built by a new
>   binman entry type that reproduces the fiptool image layout (param1
>   header + BL2 header) without depending on the vendor tool.
> - SPL enables the C906 caches and T-HEAD ISA extensions and brings up and
>   trains the DDR2 controller/PHY, ported from the Sophgo FSBL sources [1]
>   (plat/cv180x).
> - The PLLs and their derived dividers are programmed by the CV1800B clock
>   driver from U-Boot proper, and the RTC power domain configuration for
>   shutdown, warm reset, power-cycle and watchdog reset is handled by the
>   RTC driver using the upstream devicetree node and regmap, matching what
>   the vendor FSBL used to configure.
> - SPL then loads the FIT image (OpenSBI, U-Boot and the DT) placed at
>   offset 0x40000 of fip.bin via the BootROM ROMAPI, and hands off to
>   OpenSBI, which starts U-Boot in S-mode.
> - Board documentation is updated.
>
> Tested by booting a Milk-V Duo board from an SD card (fip.bin on the FAT
> partition) built with this series (SPL -> OpenSBI -> U-Boot -> Linux).
>
> This series used the help of Claude Opus 5.5 to read the FSBL and turn
> it into U-Boot SPL.
>
> This series depends on the U-Boot dts/upstream sync that includes the
> Linux commits 6645398c4621 ("riscv: dts: sophgo: cv1800b-milkv-duo:
> drop reserved memory node") and 60e4cafd3090 ("riscv: dts: sophgo:
> sg2002-milkv-duo256m: drop reserved memory node"). Without them, U-Boot
> relocates into the coprocessor reserved-memory region and fails to boot
> Linux.
>
> [1] https://github.com/sophgo/fsbl.git
>
> Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
> ---
> Changes in v2:
> - Move the T-HEAD cache operations from arch/riscv/cpu/th1520/cache.c to
>   lib/thead_cache.c, build them only for T-HEAD SoCs, and reuse them in
>   the CV1800B SPL. Set both cache enable bits in a single CSR update, as
>   required by the C906.
> - Move the PLL and divider setup out of the SPL and into the CV1800B cloc=
k
>   driver, running from U-Boot proper, and poll the PLL lock bits.
> - Move the RTC power and reset setup out of the SPL and into the CV1800B
>   RTC driver probe, using the register map from the upstream RTC
>   devicetree node.
> - Use CFG_SYS_NS16550_CLK instead of clock-frequency for the 8250 UART.
> - Keep the default OpenSBI scratch options so the boot banner stays off.
> - Rebase onto the upstream CV18xx devicetree conversion.
> - Document the SoC boot flow.
> - Link to v1: https://patch.msgid.link/20261021-milkv-duo-spl-v1-0-ee7618=
860237@baylibre.com
>
> ---
> Hiago De Franco (9):
>       binman: add Sophgo CV18xx FIP entry type
>       riscv: move T-HEAD cache operations to lib
>       riscv: cv1800b: add SPL support
>       ram: sophgo: add CV180x DDR2 driver
>       board: sophgo: milkv_duo: add SPL support
>       clk: sophgo: cv1800b: initialize PLLs
>       rtc: cv1800b: configure RTC power and reset in probe
>       doc: board: sophgo: milkv_duo: update documentation
>       doc: board: sophgo: milkv_duo: document the SPL boot flow
>
>  MAINTAINERS                                        |   1 +
>  arch/riscv/Kconfig                                 |   6 +
>  arch/riscv/cpu/cv1800b/Kconfig                     |   3 +
>  arch/riscv/cpu/cv1800b/Makefile                    |   4 +
>  arch/riscv/cpu/cv1800b/spl.c                       |  29 +
>  arch/riscv/cpu/th1520/Kconfig                      |   1 +
>  arch/riscv/cpu/th1520/Makefile                     |   1 -
>  arch/riscv/dts/cv1800b-milkv-duo-u-boot.dtsi       |  85 +++
>  arch/riscv/include/asm/arch-cv1800b/rom_api.h      |  36 ++
>  arch/riscv/include/asm/cache.h                     |   1 +
>  board/sophgo/milkv_duo/Kconfig                     |   5 +
>  board/sophgo/milkv_duo/MAINTAINERS                 |   3 +
>  board/sophgo/milkv_duo/Makefile                    |   1 +
>  board/sophgo/milkv_duo/board.c                     |  19 +
>  board/sophgo/milkv_duo/spl.c                       |  75 +++
>  configs/milkv_duo_defconfig                        |  17 +
>  doc/board/sophgo/milkv_duo.rst                     |  91 +--
>  drivers/clk/sophgo/clk-cv1800b.c                   | 127 +++++
>  drivers/ram/Kconfig                                |   1 +
>  drivers/ram/Makefile                               |   1 +
>  drivers/ram/sophgo/Kconfig                         |   6 +
>  drivers/ram/sophgo/Makefile                        |   6 +
>  drivers/ram/sophgo/cv180x_ddr.c                    | 140 +++++
>  drivers/ram/sophgo/cvx16_pinmux.c                  |  54 ++
>  drivers/ram/sophgo/ddr_patch_regs.c                |  39 ++
>  drivers/ram/sophgo/ddr_pkg_info.c                  | 110 ++++
>  drivers/ram/sophgo/ddr_sys.c                       | 635 +++++++++++++++=
++++++
>  drivers/ram/sophgo/ddr_sys.h                       | 108 ++++
>  drivers/ram/sophgo/ddrc_init.c                     | 476 +++++++++++++++
>  drivers/ram/sophgo/phy_init.c                      | 193 +++++++
>  drivers/rtc/cv1800b.c                              |  67 ++-
>  include/clk/sophgo-cv1800b.h                       |  11 +
>  include/configs/milkv_duo.h                        |   2 +
>  lib/Makefile                                       |   1 +
>  arch/riscv/cpu/th1520/cache.c =3D> lib/thead_cache.c |  17 +-
>  tools/binman/etype/sophgo_cv18xx_fip.py            |  89 +++
>  tools/binman/ftest.py                              |  54 ++
>  tools/binman/test/vendor/sophgo_cv18xx_fip.dts     |  18 +
>  .../test/vendor/sophgo_cv18xx_fip_bad_offset.dts   |  16 +
>  .../test/vendor/sophgo_cv18xx_fip_collection.dts   |  19 +
>  40 files changed, 2530 insertions(+), 38 deletions(-)
> ---
> base-commit: 42680af8d15bb49201b298ab5f62058051c13083
> change-id: 20261017-milkv-duo-spl-2e2fae6858f1
>
> Best regards,

Thanks for your work. I built fip.bin with this series and tested it on
my Milkv-Duo. It booted successfully, and I could boot Linux kernel with
an initramfs. MMC and warm reset worked as well.

Tested-by: Zhuxu Ran <zhuxu_ran@zohomail.com>

--=20
Best regards,
Zhuxu Ran

