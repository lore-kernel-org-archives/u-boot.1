Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF28A606A330
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 02:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SgD2UG1C;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E44QRz3O
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 05E4480F45;
	Wed,  9 Dec 2026 02:17:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xlD5nrbNTvq2; Wed,  9 Dec 2026 02:17:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2A49880BE0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796782656;
	b=Z1ZtaO+R+uPDRxsJHMzXR6ChSQl2DuFzB/6ilsPmYOHumlIriFMstq5GpRebrOmzFv/4
	 NpcLrjXcgT8Qnv+x+P7VLUVc+cnO9dNYordX4Fs612oGHmuk/73LWcQEsNV3IwcYipQSo
	 6Ecy4UYwttqDjP7baNWIpv/c/GjKha+PNoVcT7Ou1wneeE3LWcUWgyF30rTr4MMQhhgI0
	 UqnTX00TtO2W0DBK7w4s+MFt7N0ImH++en+/ppwdjW4b6lh5v9Keko+DjAYYCfUoN/eZE
	 KtYbKodJF/iIZ9GtrNbtld7a3NfAf89VEfrmMwv+y832dZ5i+l4/vP2MtVq1QQ9N3KA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796782656;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=SZEm0cZbU4uF8dpRMU8pWr6fwG1wNYgrI+ZP73Fnye0=;
	b=EscC5nG43bDTnkuwYmHFJpHzCAnsH4Y2FxUlgjRSBfdM4OTy5Jae32M7P9157z5TK1PB
	 kkfZ464Q1LBCmPTHPFKG8FWcRZdV3xtAhzfxnEfyEs2YRAdgcr0BUjkly/BywdTacu/kk
	 o76b6OUD8CWLTxyftLO0B9cKGXgCW+PJjx63p2gZoKKiuuPwxxbfxA5lS9nUSmcmhOf34
	 yBegSkkHRvvEbV+rxKwrj/MTsDaFizlkbxZu/kLUJ7UEDqzRhx43oRWhHF50HP+agairk
	 J8bQSLvg5BB2URcjx2+KL4rzERQ4+yPc8lnPPlV7qCwV9FYDWSdZYtxE5Kobn0vOQvQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796782656;
	bh=SZEm0cZbU4uF8dpRMU8pWr6fwG1wNYgrI+ZP73Fnye0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SgD2UG1C/PTkWk3u1ptWdbom6utMyzGdxDKL2/D1itpst0+z4PkB0J1BMdpUWVbqD
	 fvfegXZJDHLbtDTILx9jTlZahDbMcPb2vPlAE4h8LK7lNtB5d4eEMVjE+Ea957u+TJ
	 COImi7aM0AHKiRfOcQmNKaW6dHB5z0Mmk0bJPQtKf8OYmaodd42Qjfc1VlFEw7IcjF
	 DiugSXLELMIOoLOIbUb/IykTozi8GqOvfsbMlonok0aKOQBQ/lmxT9f5h6U0hLVGPe
	 MRw0flCu7SPr7fLkTMA0U4dI6Ch5U8mMsP0tv/uY+yUfd5UZ2b4hPTVM59YXWGcE4H
	 YeKyelWwV3N0w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2A49880BE0;
	Wed,  9 Dec 2026 02:17:36 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 85D4C325
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 12:51:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 776DC60657
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 12:51:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WHAnqgjnBcuf for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 12:51:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B7DF3605F0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1031"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1031; helo=mail-pj1-x1031.google.com;
 envelope-from=asai.6265@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=E44QRz3O
Received: from mail-pj1-x1031.google.com (mail-pj1-x1031.google.com
 [IPv6:2607:f8b0:4864:20::1031])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B7DF3605F0
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 12:51:48 +0000 (UTC)
Received: by mail-pj1-x1031.google.com with SMTP id
 98e67ed59e1d1-3b58cdb9088so2001473a91.0
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 04:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796734308; x=1797339108;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SZEm0cZbU4uF8dpRMU8pWr6fwG1wNYgrI+ZP73Fnye0=;
 b=E44QRz3OTzjGu6mbeLq8aEBGobsylO4UzgzR0IbmjOuC1TjVC9nRHhbD42pflrSVu2
 dnoZ2Z1z563Ux+IgYxRh359d2k8dtBhKqAY24gug9etLCQ3q1fEZh02J0cj3/UPvjUq/
 9Um99LaBjxy7MUwNbbaRD5xBJ3Vqu/u1YCTaFerZ/2/CsvDnL1b4DwVggcjYQBYK1+Ua
 v6RC83veTykWCS/qQQxdxbx5reylcXUruIGEDFpa+G4mdVOYiinZpyMczNzM/7HVJXaH
 w2UGPZXoDupbqnaYEdzxU8p3znjsQuaa9DS1oappqsdGdLXbNBd+AYVUe6Hc3uBw50On
 lJ1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796734308; x=1797339108;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SZEm0cZbU4uF8dpRMU8pWr6fwG1wNYgrI+ZP73Fnye0=;
 b=GBgxDLbBo3t7haDyqqE6X4zBKnS0zSUUDmRG5ywScEjtFHzv0UA+mwo8KSiN66mSqV
 Uc/2hX09QIj800PweCKhY4n0J/vy+KS6KJIanQzLH9cFz9ggRdGdUCDCqaem2I0nHubT
 VOGnRhnLSOLZfTM04EH8Dz8PF7Uc5Ac3CQyxS3SBFNt8UrEEf004KyiaVGBkE5d9w/b3
 JLlRm0njbrc0RV8FxeU9fJj3WphTcA4Mh+q8wfDuUrt6K5Hh01OTxCZgOddVLdwOBgqG
 wPbRgu/NENXm9+3NAmGHZpyeSgmNff/wLR59tRb/LSnAzis2zGzmm5GAEL6CTb/1JYWC
 prtw==
X-Forwarded-Encrypted: i=1;
 AL+hErHTqTPQFTEL3lQelz6+kDW7Ak+/pkCgmU6cLSXwfkEHMZQu30k/T8i1qFny+VU2Cb9oAH7Tk4w=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHa5CwwVq/R5R4fRHNSWMhAFPHxlQLIlAnCqR/Bq8GuzlfNN8x2
 cYJ07+8IS5UqBUTB32Xcg69/cetG2hGj0DAKZoNrhPsFBCNfjhL4ME+8
X-Gm-Gg: AZFdTZcK2qGvb5onZDswTAGorQrPpV3ADP9+aX7SCnbdYqk0TDE/OoB091zHUkJy6PT
 TkDlvKsWABf/XLBaJqoFeB7cP19qn2jlCxxdVk9SDOyUhd0Abt7yDqQHN3ZLOGKJ1/IpxKf0ib0
 ZIDZMEo6sm/oPEF5mFDX36J7+gkOfhF+7xi1JgRKCgCWPzxPDpKRMsdcgGN18NvmvQge5pcxyrp
 l3fx5JZtEL+i731igpmCxRWlvfqYEVGZff8vPqyU09t6LdHXodewnAYw0b4orzY4mTPL40rg8v+
 Yc3lDxikHnJxulqqQSHZ+mDWoEo/BiefTOiztBlZIutvzVdctu1LZ6lNs2ynhCvw+j+Pbl8iYhQ
 Y5MVrffb1MTFk16mqcRBGVgb5K4VTyxDyGwUYNvQ5CiGiB0Yupw0Ow4AfsDnwSlmv+FnqSFZ8pU
 kks5FJGGnl6L3dkTfJUps+O7PLdV8eNquEzyqEwGEgrSTiQWQHcYNDTmO5v2Fxf0yEdaKVqr7z6
 raVpd8Xe8vNCTgykAoWvngkgFtWm7SAlxKuGcMaaGn6+63M4yonF0N+7WxhNihRqEoUj9KKJ9mK
 j9v37hI8MGoIIjNnFOkwsJ1PzDXdOCCywI9ATZLBfxR0OZPIobtDTb16og==
X-Received: by 2002:a17:90b:2f07:b0:3ac:ffb8:1809 with SMTP id
 98e67ed59e1d1-3b5e0638cabmr10697737a91.39.1796734308220; 
 Tue, 08 Dec 2026 04:51:48 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com
 ([2400:4053:d960:1a00:580:6bf7:f37:7540])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b84f8322dcsm1808162a91.2.2026.12.08.04.51.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 04:51:47 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Cc: Kever Yang <kever.yang@rock-chips.com>, Quentin Schulz <u-boot@0leil.net>,
 Simon Glass <sjg@chromium.org>, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, Shigeaki Asai <y-asai.0816@docomonet.jp>
Subject: Re: [RESEND PATCH 0/2] ram: rk3399: Fix LPDDR4 tRFCab for
 high-density devices
Date: Tue,  8 Dec 2026 21:51:30 +0900
Message-ID: <20261208125130.408950-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAC928HYcetZN874F9HB+BN6voyqyXdM1CTLDT7Noi=5SSc05nw@mail.gmail.com>
References: <CAC928HYcetZN874F9HB+BN6voyqyXdM1CTLDT7Noi=5SSc05nw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 09 Dec 2026 02:17:35 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Massimo,

On Mon, Dec 8, 2026, Massimo Pegorer wrote:
> > The cause is tRFCab in rk3399-sdram-lpddr4-100.dtsi, which is 180ns.
>
> Is this information in the public domain? I mean, the RK3399 registers used to
> configure tRFCab value, and how. Does it come from vendor U-Boot sources or any
> document?

Thank you for reviewing. I did not use the vendor U-Boot sources.

The DRAM driver for the RK3399 in ARM Trusted Firmware
(plat/rockchip/rk3399/drivers/dram/dfs.c) writes the tRFC value to
the very same registers, DENALI_CTL_48 and PI_46:

https://github.com/ARM-software/arm-trusted-firmware/blob/87cc230066271910096e025cf07376dba6c361d8/plat/rockchip/rk3399/drivers/dram/dfs.c#L559-L561
https://github.com/ARM-software/arm-trusted-firmware/blob/87cc230066271910096e025cf07376dba6c361d8/plat/rockchip/rk3399/drivers/dram/dfs.c#L1065-L1066

The current values in the dtsi correspond to 180ns, e.g. 0x48 (72
cycles) at 400MHz and 0x90 (144 cycles) at 800MHz.

The required tRFCab values come from the JEDEC LPDDR4 standard
(JESD209-4) and the Micron LPDDR4 datasheet of the DRAM on this
board (MT53E512M32D2NP): 280ns for 8Gb per channel.

Thanks,
Shigeaki
