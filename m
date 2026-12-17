Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F211606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 00:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dGx7Tmgb;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=WB5NTjW4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 19C2340C74;
	Thu, 17 Dec 2026 00:13:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nwqVyQX_hC8J; Thu, 17 Dec 2026 00:13:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0CC2D40C0B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797466426;
	b=lny92ys1sdrcgLMnayOfLPtLv1Fbmx+ARJYaGDIRGn5cLhonhRtcMXUisYVnIin6ERpW
	 CPtfnqWVkWZU8VY96RIWLSZ8QlteuKlUwGYEQ9otsibkVsNaI1frU/l99D0H+2BW2OggQ
	 JUMwpHpmItFNOYmcPBH+TaqHE+TrmvvWs/lLbiLdIAs/qxEWWRgM+cOIgQCGp5Bp1ZHll
	 FBFjzBIY4ugMeEn/VYoYcaY9U6waUqPMzrqfrjbtWlvstuV/Z32Zbqg+oulg3JT2bD9Ub
	 y3bsDc5KrvMBqpA780xQr6X/249fIQLbKodG3SDcaCc5zswe/TiZ4qY75OfWkVrwtDA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797466426;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=DeMfenavJiBCNPIHYN4qcR3hS4wfPpfk/lVAXT3mUCY=;
	b=YK5tgjb6WQ2bOvLvY2OFv4wWoAzdkjo0CIzNYdkVObei80BZrCbRAZfQBsezdkI1nqCz
	 +yrg3wZa5l1yZQhOnwH2xa5mN+HBkY41J2NKyUSvmFYtqN7kjAY/+ziS90OfpmipBYll5
	 D03dGcKZBSpkrreK+zBUSt9Z+4PTVOmGJlyCKfz7F5hINBJM5hMEQnf2v8BJ+zqdGuKdF
	 4ml2hyKOGil8N71C6bTeypdOqb//ssbHr2zcBtQOhTJJ9UkmNoD65Hnwjlts5UndujQwT
	 LZO0V6+Muz9pZCFQi3JwEhT2pTR4zi8QBFA4CihtUhGrevxXMCVNMxon+nkpcsG1/fw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797466426;
	bh=DeMfenavJiBCNPIHYN4qcR3hS4wfPpfk/lVAXT3mUCY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dGx7TmgbKA1BjNnsE8RVykuh6YDzfxtpPbAHhnVUi6n/+43b1ieoWhLp4V3kgpu0R
	 wxdAAuOFLgbJBZvMGCHyEU3EmE8M5IlNtYQbTlFinaeVQnpDVaG3WVdk2VeTBJaqnQ
	 RMvrdJ5G4tDAiXi7la/RxS/n5wQYUtHGBz1FQeCpDDIU0FltYiwLc9iYvowoK+173v
	 2KcA4jC44Dj/0bTFUkvAzOTV8pwUwkhmQNWEaj7QnidJqmDxFHfw+2GsdM7hnG6QpQ
	 z1jpbsIWqgLycZ+UiVswH9+sFf/RoJ2wioLdEWfyZkaBNO6+innIH59NNdX++nomyi
	 XTuDXjEV34ljQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0CC2D40C0B;
	Thu, 17 Dec 2026 00:13:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id AD70BF3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 00:13:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 91CD682091
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 00:13:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VID-J--RElzr for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 00:13:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9F6A68206C
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=136.143.169.17
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=136.143.169.17;
 helo=sender-op-o17.zoho.eu; envelope-from=iav@iav.lv; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256
 header.s=zoho header.b=WB5NTjW4
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9F6A68206C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 00:13:40 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=WB5NTjW4MP9+XdnYTbiohgM3UbJAHjKBTHv7M1RElNAtY5GTSrOpzSJa9H+4pQ9stWK8oVXVjhobxMeYue7Z/3HXJ2b8CN9bYpdsW/k2KnI5NlkSYCqdjBrIRzIT8yb2pNtG26fEScMOzBmEEeAqCexy05eI+RUP/4+7WiFxz0k=;
 c=relaxed/relaxed; s=zoho; d=iav.lv; v=1;
 bh=DeMfenavJiBCNPIHYN4qcR3hS4wfPpfk/lVAXT3mUCY=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 17974663944551000.2228887704455;
 Thu, 17 Dec 2026 01:13:14 +0100 (CET)
Date: Thu, 17 Dec 2026 02:13:12 +0200
From: Igor Velkov <iav@iav.lv>
To: Quentin Schulz <u-boot@0leil.net>
Cc: Igor Velkov <iav@iav.lv>, Peter Robinson <pbrobinson@gmail.com>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Kever Yang <kever.yang@rock-chips.com>,
 Christopher Obbard <chris.obbard@oss.qualcomm.com>,
 Tom Rini <trini@konsulko.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Jonas Karlman <jonas@kwiboo.se>, u-boot@lists.u-boot-project.org
Subject: Re: [PATCH] rockchip: rk3399-rock-pi-4: Enable IO-domain driver in SPL
Message-ID: <20261217-000637-re-d2b54aad@iav.lv>
In-Reply-To: <ea33ba15-178f-4c7c-b38a-3b25fc9ecee8@0leil.net>
References: <20261103-b4-rock-pi-4-spl-iodomain-v1-1-8dfc34a5e2e2@iav.lv>
 <CALeDE9N5MB5NhLeyRiJX8TsaabLXpNCyFKu0sjoYufPaGiM5tQ@mail.gmail.com>
 <20261103-re-pbrobinson-spl-iodomain-1@iav.lv>
 <ea33ba15-178f-4c7c-b38a-3b25fc9ecee8@0leil.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Quentin,

On Tue, Dec 15, 2026 at 19:43 +0100, Quentin Schulz wrote:
> The point is not whether Linux needs them. The Device Tree is a
> description of the hardware. If it can be turned off safely, then it
> should be described as such.

It cannot when booting from SD. With vcc_sdio lacking
regulator-always-on and regulator-boot-on in the Linux DT, a plain
"reboot" came back 0/3: nothing on the console for 150 s after "reboot:
Restarting system", not even the DDR init. With the DT as is, 5/5. Cold
boots with that DT worked 3/3. The kernel was Armbian's 7.4-rc7, U-Boot
v2 on the card, the card in SDR104.

By the code, shutdown powers the card off, which disables vqmmc (LDO4),
and the reboot does not reset the RK808, so the BootROM finds the SD I/O
domain unpowered.

> kernel be able to do it?). I have only checked Rock 4B schematics, so
> it'd be better to check all impacted boards whether they use vcc_sdio
> elsewhere.

On the 4A (v1.52), 4C (v1.2) and 4SE (v1.53) schematics VCC_SDIO goes
only to SDMMC0_VDD as well.

> Reading the description of regulator-boot-on, this should only be used
> for regulators whose state cannot be read by software.

I have not tried dropping only regulator-boot-on.

> Come to it, if we reaaaaaaaaally need to adapt for Device Tree changes
> before they are available in devicetree-rebasing, I **much** prefer to
> actually have those changes rather than hack things like here.

v2 carries the 1.8 V vcc_sdio minimum of 149ff2e99d6a, but deletes the
vqmmc-supply it adds to sdmmc. dwmci_set_ios() sets vqmmc to 3.0 V here
on every call unless the core has selected 1.8 V signalling, which
U-Boot does not do on this board. With vqmmc-supply, after a warm reset
from SDR104, U-Boot read vcc_sdio at 3.0 V and GRF_IO_VSEL at 0x2 while
the card had not been power cycled. The deletion stays effective after
the DT sync.

Carrying vqmmc-supply as you prefer needs a change in dw_mmc: leave
vqmmc alone while U-Boot has selected no signal voltage. A board
without MMC_IO_VOLTAGE whose vqmmc gets its 3.3 V level only from
dwmci_set_ios() would then keep vqmmc where it was left, e.g. 1.8 V
after a warm reset, while a vmmc power cycle has put the card back to
3.3 V signalling. So the series would be:

1. Enable MMC_IO_VOLTAGE and SPL_MMC_IO_VOLTAGE in the defconfigs whose
   DT has vqmmc-supply on a dw_mmc node and whose vqmmc regulator is
   not set by regulator_autoset(): neither regulator-always-on nor
   regulator-boot-on, or min != max without regulator-init-microvolt.
   For SD nothing changes yet: the core selects 3.3 V and dw_mmc sets
   it as today. By the code, an eMMC on dw_mmc with a 1.8 V-only vqmmc
   would drop from an 8-bit to a 4-bit bus.
2. The dw_mmc change.
3. This patch, keeping vqmmc-supply.

The dw_mmc change reaches over a hundred Rockchip defconfigs, and I can
test only this board. Would you take that instead of the deletion?

> question: are the slower speed modes actually supposed to be able to run
> at 1.8V?

By the spec, no: SDR12 timing only. In practice, with v2 and
MMC_UHS_SUPPORT off, after sysrq-b, panic and watchdog resets from
SDR104 U-Boot reads vcc_sdio at 1.8 V, GRF_IO_VSEL at 0x6, and "mmc
info" reports "SD High Speed (50MHz)"; the board booted 7/7. That is one
SanDisk card.

> Another option is to do a PMIC reset if we detect a warm boot, to force
> the SD card to be restarted in 3V mode.

I did not try it.

> question: what happens if U-Boot switches the card to 1.8v but not Linux?

U-Boot does not switch it on RK3399: rockchip_dw_mmc does not parse
sd-uhs-*, and dwmci_setup_cfg() sets only 4BIT, HS and HS_52MHz. After a
cold boot with MMC_IO_VOLTAGE and MMC_UHS_SUPPORT enabled, "mmc info"
reports "SD High Speed (50MHz)" with vcc_sdio at 3.0 V.

What does happen is a warm reset from the UHS DT into a DT without it.
In one run (same kernel, DT without 149ff2e99d6a) Linux set vcc_sdio to
3.0 V and ran the card in high speed at 3.3 V; it read 256 MiB without
errors. That is out of spec, as you say.

Igor
