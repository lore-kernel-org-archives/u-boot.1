Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D44F606A330
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 00:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ixCRm6B8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r7y1qglO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F171F85FFC;
	Fri,  4 Dec 2026 00:35:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id smZmMQNcNbiW; Fri,  4 Dec 2026 00:35:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 479DA86435
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796344514;
	b=N0zwQmL1JvWQzFWIRU4B6yfcrbRGwfQ2t7a3nQfGsMq+8qV4ewRMoDj50jKLk+4+8LNf
	 aQctAdKz430xmjmSRY0r2MxFLFnOg/9EdeiVAq1z+PDIssasq55D8p9ObW8jaxC8DY04X
	 MgpG4SRtJZmyZ1rkxDqHzBi5E0+LW1D3nuYzKErwGV0eXhlOFVN1GqRU3tQ3CiMvshGfF
	 rOaTS+bgCAEvxTvFik2JtppU+9TMy9fdAg+To1uxRCK70nOBJBZcaBkzmjaQJ+c7A6ZsE
	 8dqiT6WeUxqvYPJQ7VP/ekWLx/xMu8aT8n1Dce5AjHsTl1kebmROvU9UmGBTCy6Aa8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796344514;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=lbWrFU8CIqZVt7FM2QR+6RztS8OPaiZpYTcz70tCZrY=;
	b=SFpOlCsCfDbiSZv8SKRfJT2xM4dQqJYswpc1iSOIcxOl/UY8L99bueu5nsltJXbTT+3Y
	 XWulBvWNRqU8EQ4gUkDBLTvOGG3+yR7/KACrhq1wpIXg31CwuRbra31v2glgbgUpNFKkG
	 wbJm15Yxu/r8hRb3vBXisiVshTlElGEdHLxvTvoaUtXidDaYaBdfXRIC0Zo+bhlJkm9NS
	 JDeDmMegmX4KWxX2OfEMliaNNSWZTqow1uJ4YWo0htlvGMxWcqoa3geFGmyTQbWteZ4AL
	 KivA1rQPDWhTOHw33/QCSk5TP7ffRhmAm5ePunoDVsj7UDzfKOpmuzN6hCDTi0eEksQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796344514;
	bh=lbWrFU8CIqZVt7FM2QR+6RztS8OPaiZpYTcz70tCZrY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ixCRm6B8pcdfDq2dOHqtzidQYFyGbCqWlGxUGeeW7wcPRUhY/ldWBmuZF/PYd9DU7
	 Mn/xKizO5FvB9p7jB1T0RAyLgHw/jkCO32cW2BQI/NUny9zMgrXVE02ghOarFxrgN5
	 ip1LqAEnUlzNcWqr/v3SAR8f86Wiz2/K73M11mM4qOadgxdvfsUP/dXYd0vqEQjOCS
	 P9wh399Y2/BlhG9auiqEiaNXGy3zMPEkRGTzQh5xHHDOmJCIV367BaBZVYmAawXCEr
	 UsVvNS4mEQxSft1bK4adO3EHZBRbscK7HitSGHHMC31mqcVcBZ51bL4B85mUCThGS9
	 Wgyma4KBG9AwA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 479DA86435;
	Fri,  4 Dec 2026 00:35:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A529536A
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 00:35:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 79B4B40D9A
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 00:35:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4UkiggECXkxa for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 00:35:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B14A940D97
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1335; helo=mail-dy1-x1335.google.com;
 envelope-from=weihong.guan@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=r7y1qglO
Received: from mail-dy1-x1335.google.com (mail-dy1-x1335.google.com
 [IPv6:2607:f8b0:4864:20::1335])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B14A940D97
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 00:35:12 +0000 (UTC)
Received: by mail-dy1-x1335.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso847363eec.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 16:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796344511; x=1796949311;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lbWrFU8CIqZVt7FM2QR+6RztS8OPaiZpYTcz70tCZrY=;
 b=r7y1qglO7snzLOiyziNabCwgYRLQTqN+9YzP+WO0RLkfVRdc1L53maO4Yn+22v2odm
 9yPcGjgnL61AlEFQ2owZyRwQfZp7DDfbtLBzKKpZASwYkXgPrSquERrBld4PMJmd0bNy
 p94Q/zSqJFMaueBc2CkcOn/ynC795j4VCOFVkGQpgNph5c3n7i/ZsMhLRuOERxsWqnfN
 keB0YsDBgssbQGTTHJ3KCENYB5ZLirJDzJkks6i952SLzSqB6lQJiWbm+GcS/FGsJJn1
 QHbc5oMeMqAhfZSekVAgU9eubT48q1BKiIJFaZ8c+VtekhzUwlP/FK8AnKsVq2b0uQJh
 Lmag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796344511; x=1796949311;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=lbWrFU8CIqZVt7FM2QR+6RztS8OPaiZpYTcz70tCZrY=;
 b=bPkiOU5MNewUVrSE1axl+FVH5GJKfEw553a5Kfn/drJEwxFnzUsNQwzULhJyLFKE3u
 rcQDbRsOfvB49cNeS+zTvFSMJgdbC3i1sLMBMtGj3Z2C/AUBqjY73paTvNmOIbQJHdH8
 GXcGACCOW13AQdo3j0H4gHHwLwBQ0lKkwURyQOE1AZULiK6laf3YClNH/I6Y907T+N+l
 ZsLzQNVyhnJW4T/WeJDOvN4h2Hl2WcrSLtib79VOSytLMAWxv0qJPjQ1UqphMnCe9xzX
 r0mOkhK5a+Bb+ERFqLqimWXrVC3zGhV/YNAKmuYzMEsg9Vnv7UEpcqgAjH004vntjNOC
 tcvw==
X-Forwarded-Encrypted: i=1;
 AL+hErFhDBiYIZFk2xPhQNdVhMWmFh5/KsqRgtRhcKLtfVYdINiuc2TQsAl3HATpLL6Q7FvlyKyhVJs=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8u4Ahw0TDfB/T9ySulhs81/YfOp9Mf2pXZsp1FOxl2x2hlJHKV
 chp7vx8GT/tEoZZ+we3rBussR9IMvgecLFzt0eWTBpdMJvsNk6BOuviuf2fMYQ8f
X-Gm-Gg: AZFdTZcNj2SwVHubXbFrF/KRTonAV2OaV4wvwXvR/TA0umYmKgamqnzjPwNkjFTwBdJ
 +CD4rX6Wecr4FsJOXqTpayX3HBFBCfonzodha7tVqhi9XKjzgTJlmhl9QG8Y3NQSUh+/RMBbgVe
 3ItAJI38B7g/l/aZqgxSsVvlBZzTj4gR6AnCRmL3TK24ksVP3/T/+847FYPJgJoEjDlhlE0NUAd
 DkoHB2LGSLdJHLzZtGIxfnft9b2yB2ESO3vxD2v6s5BzbMdpfIAeInsobt6GTKcMS3SV3QXnjSs
 RzFLZh5sFP/jww3BMTYKRkIWdXwxTHo6k/vg9tcVO0j5xQUQ7tFHBTB4SW8GcqEhMhEikc91ZUH
 SHS/DZpgVdgmp+clThIKr8RZgKH93PNLNlqV8NkNDlYd0xej7bO1iWn5Z8WMVmBDVEoTojykzJA
 ndgL8zpl8byzmuI9x9m9G5HmKMam63xr6DxQkLRxapWUi6/bHg+fLyvys7ns+9qKGwSHu5Jesm9
 QybR5HXmGOy1DuFC/0E+AHrKQaPnJILe7qEr3PzgF9BQ/JXTpNEJtsw44tfC/l5PhQlyRUyTN5U
 iO+ovFSAz2xv4Heo4yoB0dOnOK+xJ4XaODTDduzutQHyAAcMAgKZiOT8sixF2pPVCStMkib7ucI
 =
X-Received: by 2002:a05:7301:4307:b0:386:da66:671f with SMTP id
 5a478bee46e88-38752153c05mr498179eec.28.1796344511318; 
 Thu, 03 Dec 2026 16:35:11 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521c17a3sm1631719eec.11.2026.12.03.16.35.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 16:35:10 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jonas Karlman <jonas@kwiboo.se>
Cc: Quentin Schulz <u-boot@0leil.net>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH] rockchip: bootrom: don't return to a boot ROM that loaded
 SPL over USB
Date: Fri,  4 Dec 2026 00:34:07 +0000
Message-ID: <20261204003411.770363-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <2e4c5f16-6015-42c1-8827-b0d38d5fd02b@kwiboo.se>
References: <20261203114139.678360-1-weihong.guan@gmail.com>
 <2e4c5f16-6015-42c1-8827-b0d38d5fd02b@kwiboo.se>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jonas,

On 12/3/2026, Jonas Karlman wrote:
> A better approach is likely to just return early from this function when
> IS_ENABLED(CONFIG_ROCKCHIP_EXTERNAL_TPL) is true.
>
> Normally the first blob that runs after BootROM should check for the
> BOOT_BROM_DOWNLOAD flag in ROCKCHIP_BOOT_MODE_REG, then clear it and
> return to BootROM with x0/r0 = -1 to trigger download mode.

Thanks, and thanks for the emulation. You're right, and my commit
message was wrong: I said the boot ROM acts on the flag by itself. My
only evidence was that no DDR init banner appears after the flag and a
reset, which fits the DDR init returning before it prints just as well.

Following your suggestion, I found I should withdraw this patch. On next,
no board with an external TPL builds bootrom.o into SPL at all: it's
there only with SPL_ROCKCHIP_BACK_TO_BROM (phycore-rk3288,
popmetal-rk3288, rock2) or in a U-Boot TPL. In my tree it came from my
own board patch for the RV1103, which selects ROCKCHIP_BROM_HELPER for
the BOOT key on that same wrong assumption. So the case this patch fixes
was of my own making. I'll drop the select there instead.

What I'd still like your view on is what's left. Tested on an RV1103
(Luckfox Pico Plus, Simon Glass's RV1106 series, DDR init
rv1106_ddr_924MHz_v1.16.bin): set BOOT_BROM_DOWNLOAD, reset (the board
goes to MaskROM), send the DDR init, SPL and U-Boot over USB, then read
the flag at the U-Boot prompt and reset again:

  SPL                            flag at prompt  after reset
  -----------------------------  --------------  -----------
  this patch                     0x00000000      boots from flash
  your early return              0xef08a53c      MaskROM
  no bootrom.o (no BROM helper)  0xef08a53c      MaskROM

The DDR init sent over USB prints its banner with the flag set, so it
doesn't act on it then, and it doesn't clear it. With nothing in SPL
clearing it either, the next warm reset after a USB recovery goes back
to download mode. That's how Simon's series behaves as posted, and by
your emulation of the v1.20 blob, which doesn't clear it either, other
boards with an external TPL may behave the same way.

Would a clear in the common SPL code be welcome, e.g. in
arch/arm/mach-rockchip/spl.c: when read_brom_bootsource_id() is
BROM_BOOTSOURCE_USB and the register holds BOOT_BROM_DOWNLOAD, write 0?
Or do you see that as board code? I can only test it on the RV1103 here.

Thanks,
Weihong
