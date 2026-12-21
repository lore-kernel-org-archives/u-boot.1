Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E96E606A333
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 20:34:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Fa4jtCuM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AxvJdrAj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 463166071C;
	Mon, 21 Dec 2026 20:34:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mIxI6O8g423d; Mon, 21 Dec 2026 20:34:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1F796607BE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797885286;
	b=XgApzSZQZodWATAGj4BqxmvKxnS9zyaPhodWSyP+STrVIHaDeR4eCsUr9Bjo+vBS4/mD
	 +L+B5KP8gOTro22rrc3cFdpbUnNB7abXSxl7r4ZmYiO+YgjqFN82Am+/57frp4dAIPYRq
	 kHlvKsLU+LEHQiTRpXsVTv5pYS5Xca+8Pix+KtwnrVy7VlMcP8Q16ItP95hfglvs6iSPF
	 /4MmWXLz7XtKGa/4/bZlqSHfFDsqE8PJxeZJ6WmZFVwcaCHTjmLELfO5fYqjPowP/Lhed
	 tqQaDZmqGcpogQ466GNfQeYzxmlYg5LcqWyKuIVKmMVhaPSkLZLBjJPQyYBDQdXJJ3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797885286;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:In-Reply-To:References:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=bU9b0Ecu/CAQLouMODkhiBFkaeS2D16HEsRDCmGzYTg=;
	b=INcdiKZHQdPDfWQcRwl/WAURWWuccd/hwCJUDr+ulVfDQtb1/rbMgcNXrDrHI81GpQKD
	 Em1uV3Ad/BgiHPw21vzKLfATmaHXabOpm8cLGNFJOsavn/cyauCaUgy0s2oxjc0bSm3Fp
	 R++0sBLTBqZUJSBV93p1vYiOX7Y9CAG61qaKWkoYtNcAoimnyYYsPExMyLaGMciIV+4qi
	 TpzbpLxunhsh45Wse9TWS+aRRr0WYJ1RXKOjOO2h+XxuYAI4rHjqBL0V9z4Si9sZvq8ZS
	 aDrZZcPaKM/i0o3teYajYxfEnVqigedKGf91K/TGpStB5zvrlt/VknEwhMWmCX3fU9w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797885286;
	bh=bU9b0Ecu/CAQLouMODkhiBFkaeS2D16HEsRDCmGzYTg=;
	h=From:In-Reply-To:References:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Fa4jtCuM9PG6O4btR3lXu5CIRkiLll17064QLNWKLsrDNX/GAlOBwQf9i6lZ8DG9M
	 En8gz2rlccdmpqCCvL2zZX9F9M7/fW/dYebatBBviNyb7ridq4YOTmQH4VH3ynCw8j
	 Fgc3m35X/8N8PuBx5k3wIG29kawkYC47gHMiffwG2vgROIsGQ5kFT87y9Fd6GKCS0G
	 kXVBGxIzS1n8bofRWT04Zr6Geemmr8Zr4DWyzO+T+ul54K+LgeZx9kUalkYKOQmmzX
	 4yio6HdCODSMo/J5fqPC0WcABUV+K01PC/IgNQ9emj1noE00bijNTJ/7dEGkHaD0Bj
	 vR9rh2Eszrrsw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1F796607BE;
	Mon, 21 Dec 2026 20:34:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B63A225C
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 20:06:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A7A7F80C86
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 20:06:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CdchMfEtibw0 for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 20:06:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F24A580C68
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:39::7"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:39::7;
 helo=mail-pj2-x07.google.com; envelope-from=foxredlabsdev@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=AxvJdrAj
Received: from mail-pj2-x07.google.com (mail-pj2-x07.google.com
 [IPv6:2607:f8b0:4864:39::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F24A580C68
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 20:06:32 +0000 (UTC)
Received: by mail-pj2-x07.google.com with SMTP id
 d9443c01a7336-2f547eb30e1so1291825ad.0
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 12:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797883592; x=1798488392;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=bU9b0Ecu/CAQLouMODkhiBFkaeS2D16HEsRDCmGzYTg=;
 b=AxvJdrAjkguZCq5gfu0jtHgnOyvTvo7byy20AsSCPFTHAU9NwCqUE+46MpIICOaEEL
 lCKVBn/ozewAJBWGhPC60tu6LIKM5UwTfSQKRKjAMRqRAw25NL2JAig8E6zWzNcl67WN
 T6CKCO90q7oHxzJya0mJQskf2QZLAuEpbQnZ7PoBU4HLra2S7Q8iSnM/YWiC2DPcPlky
 qrVTOmWmNUrxs0B9VVSA0h5hbJJYkzq1EwAHnCMJoKWaQoQ0GH+26TSgEdaVt0fIlZhW
 7/VsU1lPoTwETNWz8+bKFQpjoCs02PDwkZFPn4H4LdMIEwFjEcyWkLnfrP1GvNKYr2O3
 JXqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797883592; x=1798488392;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bU9b0Ecu/CAQLouMODkhiBFkaeS2D16HEsRDCmGzYTg=;
 b=RzJfrhykN4Bi2Mdm2ZT2d5xDP3uG/l2EqmYUsc8+9R9CNeGVno43G08ebL7jm8mVNf
 TT5deCFPpp7EGaLeMr16H0ogNGEPxbG9ldn/eOh10k+hYFVyswkbmmrqbyASG8WXGS0S
 W5nlvtUE/ywDsp6MVGpKdDB2s7MJsDLJtuybqtrpfJnJiy+5vs3BjiBs+yHueaC5tP/4
 P8Tofq3Pd4zHKb9h7+mkA++3Hz6sAs3YnAuoxfy/VWmL2T6OiNfcnUxZMhDv/hPhiPFV
 0cghkfdgACoZJbARbLbfHozhdYKVWj6E8MXXwRizjnZ5YH/v3iu2T3QE72g5lpp3q5Zj
 aHZA==
X-Gm-Message-State: AB4q+uEJLQrY7mj4B73K7qXY6c5gtUe5HQLY792t4ReEMrAc4cbAF9JA
 Acbj49w/wzyD61gV5hVpzAgzrJCHgwmAVW6XQjqdGpbPZB/4tFPoS6f657XpF2FScQlCN1IhkIM
 bflR1iUFNLiPvlU67uA3yJH5SoiFkkW7pkD/pF77zLG7w
X-Gm-Gg: AZFdTZclOzto9fBKPXuQSheIFciNfg2TlT+zbN74S6m/afzJeFDFIfV4qyaJ54po31W
 2pp1SOgDvT0o42QTQU3lMmAPLTxppdg4URWEVI9r4l9ZZCG1i05wzfgZzK7c9oRcedkwBu9wzWM
 3pbywcrBtqUpto9G4O8/GpkJqpULEJAv7Hz/MNGiYWeIHRCXKfR1BYhI0/t09tisFV+jDukZXzG
 v8ZMIbFXQpS6b5VDfHjxmJx3nsoT1ZwQ9B/LzKsJqbA6mVmaWiUOG5HulHricH7tjlbE7iJpfIh
 Yv7Bd1paeLtaG5IdL5wos9+yq2HsOszI4aXisxTA/4ZheVQkE/voguA0m6weXAuNUJcE7n0L6N3
 q9AJHJMtU0dB8w7zLFPrztPYx44GgGcEruqQZEtShTh8Kagnui2CBZwJZE6SWVgjM97IGvKr+
X-Received: by 2002:a17:903:3bcf:b0:2ef:e20f:3edf with SMTP id
 d9443c01a7336-2f58cca208emr63896925ad.13.1797883591745; Mon, 21 Dec 2026
 12:06:31 -0800 (PST)
Received: from 351556574780 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 21:06:30 +0100
From: Fox Red Labs <foxredlabsdev@gmail.com>
In-Reply-To: <20260804-am62lx-v4-0-01746157643d@ti.com>
References: <20260804-am62lx-v4-0-01746157643d@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 21:06:30 +0100
X-Gm-Features: Aa3M54oCR7ef3AsURSpwhm7BDGGViGCoEpcY9YJWxjcs5T6G-nZ-aVY9dee9-LI
Message-ID: <CAFbhTE1Q8aS5S7_SPMShuETpwtOYqCSO2nK7yr9+-iZSSt0a8Q@mail.gmail.com>
Subject: Re: [PATCH v4 00/11] arm: mach-k3: introduce basic support for the
 AM62L
To: u-boot@lists.u-boot-project.org
Cc: Bryan Brattlof <bb@ti.com>, Peng Fan <peng.fan@nxp.com>,
 Tom Rini <trini@konsulko.com>, 
 Dan Carpenter <dan.carpenter@linaro.org>, Anshul Dalal <anshuld@ti.com>, 
 Simon Glass <sjg@chromium.org>, Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Aristo Chen <aristo.chen@canonical.com>, 
 Udit Kumar <u-kumar1@ti.com>, Andrew Davis <afd@ti.com>,
 Daniel Golle <daniel@makrotopia.org>, 
 Johan Jonker <jbx6244@gmail.com>, Vignesh Raghavendra <vigneshr@ti.com>,
 Paresh Bhagat <p-bhagat@ti.com>, 
 Swamil Jain <s-jain1@ti.com>, Neha Malcom Francis <n-francis@ti.com>,
 Shiva Tripathi <s-tripathi1@ti.com>, 
 Apurva Nandan <a-nandan@ti.com>, Chintan Vankar <c-vankar@ti.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Siddharth Vadapalli <s-vadapalli@ti.com>, 
 Hrushikesh Salunke <h-salunke@ti.com>, Manorit Chawdhry <m-chawdhry@ti.com>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Mon, 21 Dec 2026 20:34:27 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Aug 04, 2026 at 04:54:59PM -0500, Bryan Brattlof wrote:
> This series adds the initial support TI's AM62L SoC family along with
> the AM62L-EVM reference board.

Hi Bryan,

I gave this a run on a TMDS62LEVM (AM62L3 EVM, SoC reported as AM62LX
SR1.1 HS-FS), booting from the micro-SD card with the doc's "SD" switch
row (SW4 11000010, SW2 0100, SW3 0000). Two builds:

 A) v4 01-11 applied with git am on the base-commit baa64b2f892,
    U-Boot 2026.10-rc1-00126-gb1126326c2fd
 B) next (b93210ed5f) + your "[-next] firmware: scmi: guard
    dev_read_u32() with dev_has_ofnode()" + v4 02-08 and 11
    (09 conflicts in doc/board/ti/k3.rst, 10 is already in next),
    U-Boot 2027.01-rc4-00841-g1615f75047e2

Firmware: TF-A v2.16.0 (make ARCH=aarch64 PLAT=k3low
TARGET_BOARD=am62lx-evm all bl1; the doc's line without a target
builds the same two files), OP-TEE 4.11.0 (PLATFORM=k3-am62lx
CFG_ARM64_core=y), TIFS from ti-linux-firmware 9ad14a1a. Debian GCC
14.2. No build warnings and no missing binman blobs.

What worked, on both builds:

- tiboot3.bin / tispl.bin / u-boot.img on the FAT partition boot to
  the prompt: TF-A BL1, BL31, SPL "Trying to boot from MMC2", U-Boot.
  First BL1 line to the autoboot prompt: 4.3 to 4.7 s over 5 boots.
- "reset" at the prompt goes back through the ROM every time
  (4 resets, 2 on each build; BL1 0.53 to 0.54 s after the command
  on the 3 that booted this series again, the 4th booted the old
  loader after I put it back).
- DRAM 2 GiB, bdinfo bank 0x80000000 size 0x80000000.
- mmc 1 (SD, 119 GiB, 25 MHz legacy) and mmc 2 (eMMC 29.6 GiB,
  HS200 8-bit) show in mmc info (partition tables listed on A);
  nothing was written to the eMMC.
- bootflow scan -l lists /EFI/BOOT/BOOTAA64.EFI on the card and
  starts the XHCI controller ("USB XHCI 1.10", root hub only; no
  stick plugged, so no USB storage tested).

With build A I also booted Linux: booti of a 6.18.38 TI kernel with
its own dtb from mmc 1:2 reached a login with Ethernet working in
Linux. One earlier power-on also reached a Linux login through the
default bootcmd (the kernel showed EFI by Das U-Boot), but I did not
have the console log for that boot.

Things you may want to know:

1. No Ethernet in U-Boot: "Net:   No ethernet found.", dhcp fails. The
   defconfig enables TI_AM65_CPSW_NUSS, but dts/upstream
   k3-am62l3-evm.dts has no CPSW node and dm tree shows no ethernet
   device, so I think this is expected until the DT lands.

2. OP-TEE does not come up. U-Boot prints "optee optee: OP-TEE api
   uid mismatch" and Linux prints "optee: api uid mismatch". My guess
   is the TF-A line in the doc: without SPD=opteed, BL31 may not start
   the tee-raw.bin that binman puts in tispl.bin. I did not try a TF-A
   build with SPD=opteed, so that is not confirmed.

3. With build A, this appears three times per boot:
     ERROR:   Agent 0 Protocol 0x10 Message 0x7: not supported
   With build B it is gone. My guess is c8ca75a6de in next
   ("firmware: scmi: check if BASE_DISCOVER_AGENT is implemented"),
   which skips BASE_DISCOVER_AGENT when the firmware does not
   implement it, but B also differs from A by the rest of next and
   the SCMI patch above, and I did not bisect it.

4. Small one: the MMC devices are numbered 1 and 2, so "mmc dev 0"
   fails. Fine if intended.

Not tested: eMMC, OSPI, UART and USB DFU boot; USB storage; a Linux
"reboot" into the new TF-A; secure boot with real keys (HS-FS part,
images signed with the in-tree custMpk); suspend.

For the series (build A, v4 as posted):

Tested-by: Fox Red Labs <foxredlabsdev@gmail.com> # TMDS62LEVM, SD boot

Thanks for keeping this moving.

-- 
Fox Red Labs
(TI employee, posting as a hobbyist. Not an official TI answer.)
