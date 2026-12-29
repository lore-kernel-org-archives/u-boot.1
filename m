Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 138DF606A686
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 17:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=utT4vbhN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f72rBMBc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E385080E28;
	Tue, 29 Dec 2026 17:33:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 88fpxuAmF0Dy; Tue, 29 Dec 2026 17:33:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0791380E1A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798565628;
	b=kHbkO6rPmx5ALnTIx+UWJtV916Scl1NSVJIiwiLerdFKLBK52CPWVfBRtdtTPoEBcP5N
	 oIfcrooAZQxbzQFfS46yIoYYumAIMMNCiqhmy5hna3pGn33m0/x23k5Q94MPtpfQVoLLF
	 aRWGtZcjQkyFEUCr60gRo0k0yds+tcMEx15biRmKZELhgRbrLeWX4Ib+O9ELWgF9MB5BG
	 fWMC3ySNlVvroNw18gMdXkgykm6M6q2qWTRO8wgCakEFB1Hgf2bm2UAU5raqsNCunMfC/
	 +cWS+NvloOh+B7PUEuuqQpkPDjBDVNkfIMrHrarXzbH3N3p4beFygnzAn3ytGiAaIFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798565628;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=pOfOd6xCOxhmnlltJGrYnPb1SvrHN7Q4hbU/onV+3Vo=;
	b=OBsNbmRG4lGJdOZ/v3HRjwC4S4QE58zSRGGdk9zRDwBe8HpK763yQYb5vATaiamnkzlD
	 AOYEmU2ou6MFRw4i76zH0WJXX6cFNwrqVp1B4yj0ny+if8lDsSaLhmA1PQGMGVrg4rswS
	 giRaDxhUhXoeQRKAcrEoBeBf1Js0FD1P5V89v2mD/iMwIUp+UZB64BV5RfJFrUytvFOKj
	 1izx6xmmlElnqpARE4ZyLeeGa38PCvSZoH3/N7RdpCL4HChBj6kaQQfRnbDB+7zDYmcYQ
	 DpIOFaQ0wgBH5no9TwM3vYgNNb1TvfzVdQ5CiVRiXEnhrsbqKwvDObS4s6TY+kSgOjg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798565628;
	bh=pOfOd6xCOxhmnlltJGrYnPb1SvrHN7Q4hbU/onV+3Vo=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=utT4vbhN3LOtFeqPg9jle0VpXM7RqimK6eWLf9Ol/WgeGRiVpX2E3bu/QXG0v5pSC
	 77KzdFoEF0ep0kBsTAgcYn2ZW0h1R6/zpu1tJJ7+lRisQwP49z2kqbbUNjfVVmcd/j
	 TTmYbCXbr0u5vkuyP3MDvcRB2Jd/TW+9ZSn38h9ZLh5Oh0BPmFqaXEG+BMda5R3T4J
	 V63boQSQp3AFsA8SRNzIFajHbblNJGd8bg9EPek4C7z8Wctk4B/w/fAVCbqDuivzGE
	 tIihGA75J5jJcrOa9xX9RzWffoEcyrTR9sYkvBECvTcLL1BMFUsCR1kWICFYrT5vOp
	 yg84HrEAj1SWQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0791380E1A;
	Tue, 29 Dec 2026 17:33:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 54AC79D5
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 45F4F401CE
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AVxhizYr9cJz for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 17:27:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 1F124400BC
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::535"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::535; helo=mail-ed1-x535.google.com;
 envelope-from=krzysiek.sokolowski@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=f72rBMBc
Received: from mail-ed1-x535.google.com (mail-ed1-x535.google.com
 [IPv6:2a00:1450:4864:20::535])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1F124400BC
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:10 +0000 (UTC)
Received: by mail-ed1-x535.google.com with SMTP id
 4fb4d7f45d1cf-6de3cd256a3so2055826a12.0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 09:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798565229; x=1799170029;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=pOfOd6xCOxhmnlltJGrYnPb1SvrHN7Q4hbU/onV+3Vo=;
 b=f72rBMBcHY9O3xNMFTdXksjhJ1+QhvuQdNtF6ipZS2yTdBkaKv6ESuObVkjQLqxcq4
 /p8qXpL7J+uxrr2jiG3JLpkugoQE4bJyfCkQBq6u4PZQzr53+SGnZEJ7MlHaAXVirIkm
 OD1SWWYjb9posl8IR6H5uuVJMcd6m9aBG9Moksx1P5HeS3oiNRTTCwepwQRCHsPWjdGs
 E7qslHPxQ+hhpwRwxII8M9oOS1TjaiLz15Ry8jlTHCsS8URdUcf7U0v+u02a4u4YE5k3
 2q7kcYn2icFW6WiFYPLAv8NQ9D5B7NyWTackL2j5iGpK9ndtUnm1IUcb9RwiEVmBleKa
 TmIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798565229; x=1799170029;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=pOfOd6xCOxhmnlltJGrYnPb1SvrHN7Q4hbU/onV+3Vo=;
 b=s1yRpMe1WQjBkHqWoXRnycc3vREmyeIv1BwMB8ahGKs0TpFCQD/T3fmmuaJeIYazcM
 ajokknsTK7JSGEeb5m+UWgnnsYt9gjfogtWRfpDnnWAV+l/GyOOSiH2fTjBER3qlpYT0
 9/BcfWlBl+wFMchEyakzk2aXf5Ldeo4TojJltnFHP9+Kpsw9qZFm7oMcFL+eu0RIQKfM
 J/MBcVVJo2vkRXrK3uKRiXlIU4/mOYTcvDm7IDkRQMtrDwyxAWOVyl+IIuLKSf/Nvod3
 InbkoSLWz7miv20s4aeRX2ulmCYNYzwihXTEx2tuE/hpwb1aePO8bbypRD4pzimTtAsb
 XyZA==
X-Gm-Message-State: AB4q+uEXE0YJIvLxvUTW5e7iZEOpHcMtP6Jd76ec2vbl8McFWBssD4KR
 pWzqPPQXJOW34ZtAv74a6B9VZ5fRPAPyDwvEfcCpTDwc9InTZjOkw8WO
X-Gm-Gg: AZFdTZe3+bGcqD78JukuPQWSWz52SnxrlIufXDsf0vdpAT0JF2t7PxDbSJK0iMyLAzt
 5RHel6NTcDit8+fTIQaTJj40gAvieFMSfsiUagxqBuL1BlU2uxtFpeQDacjvMQdqgUWSyiG7uRG
 HcQEcRoZpO/rTBvjGTM/9GE7zdxsq/V/74GjAYeWiERmH8oGw+OvNnUJ3nufR1o/KcXiJmyftMu
 wEQe3PymkV7MyCuir1r/sOYlCGcQ2BfGLAx969IRenf+4lGxbvt7ZgJkUfRjlzFRXwQMiC9NAAO
 TMfmXJ1zVFKmpo0Q2MbPTALTpn+PmATfs8VMwTJmTZeBEOtPJXhtDVmPyl7bWPYGcU4onNwIfbB
 IYMzh94X3/lSTGIhCU4yOfiSBSblI+DdQeC5IXJ9Gh1/9Kb49XNONyFZdlqMLY4DXtYHVB8Lta6
 GK9HE5QF79HGh8ZMUoZQK0DLEQvCgfTCIMLaDU/w3J5+51jDiaf4+/fahAISUCesy9o8tdozqFJ
 FWhyvl8nQLhzzm8esNCa27zJj8ukPzH4L+HRbP2+kELnwa25w9kWWVE8qbWmoxtwuBt+jnmmrld
 iFB2XAstu2Ud+ffR8j4Kwp/XaDflUOaTwk6///cHDJ6WEQW6usugw/xXbfQ=
X-Received: by 2002:a17:907:9281:b0:c55:455d:18d1 with SMTP id
 a640c23a62f3a-c59ea80eea6mr1443961366b.35.1798565228901; 
 Tue, 29 Dec 2026 09:27:08 -0800 (PST)
Received: from [127.0.1.1] ([195.136.82.49]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6374fdsm879135866b.62.2026.12.29.09.27.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 09:27:08 -0800 (PST)
From: =?utf-8?q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
Subject: [PATCH v2 0/6] clk: rockchip: fix the PLL lock wait and the RK3128
 SD card clock
Date: Tue, 29 Dec 2026 18:27:00 +0100
Message-Id: <20261229-rk3128-clk-v2-0-77bba1e6501c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Nyw6CMBBFf4XM2ho6IEVW/odhUcoAI4+aFomG9
 N8F3Lo8ybnnruDJMXkoohUcLezZThvgKQLT6aklwfXGgDFmElEK1ycSc2GGXqhUpkmmc0R1gW3
 wdNTw+4jdyx/7V/UgM++F3ejYz9Z9jrdF7t7f8CJFLFROTZ1eq0Sb5taOmoezsSOUIYQvIxz06
 LYAAAA=
X-Change-ID: 20261221-rk3128-clk-741436a82275
To: u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Quentin Schulz <u-boot@0leil.net>, 
 Tom Rini <trini@konsulko.com>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>, 
 Pablo Mazzini <pmazzini@gmail.com>, 
 =?utf-8?q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798565228; l=1869;
 i=krzysiek.sokolowski@gmail.com; s=20261028; h=from:subject:message-id;
 bh=GjALSf1guO+0e+xdFGlviDhCI0mpQD0z+41QENMpUew=;
 b=tuMYCyXypLVuIB9OTtjQNuwD4cGltcpV3HbP/pyD2K3l2tx2mCvs0j1P5X3nMoOcPU5Gzq5gJ
 RC3rsk02rZACbN7JRD+3mWMrQAvWnd/uUivfnafuoSzrJ9IPQL3znr1
X-Developer-Key: i=krzysiek.sokolowski@gmail.com; a=ed25519;
 pk=qeeCHf+lXP5Q+6LakjbiVVxxcDVYb7Op1WMfhoaK2T0=
X-Mailman-Approved-At: Tue, 29 Dec 2026 17:33:45 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The clock drivers for RK3128, RK3036, RK322x and RV1108 test the PLL
lock bit with the wrong polarity. Patches 1 and 4 to 6 fix that.
Patches 2 and 3 are for RK3128 only: a timeout for the PLL lock, and
the SD card clock.

The PLL and set_rate changes for RK3128 were tested on a Powkiddy A12
(RK3128) with v1 and are the same in v2. I have no hardware with the
other three SoCs, so patches 4 to 6 are only compile-tested
(evb-rk3036, kylin-rk3036, evb-rk3229, evb-rv1108, elgin-rv1108).

Patch 3 overlaps with an earlier patch from Pablo Mazzini, which also
handles SCLK_EMMC:
https://lore.kernel.org/u-boot/20261210020009.323501-2-pmazzini@gmail.com/

Signed-off-by: Krzysztof Sokołowski <krzysiek.sokolowski@gmail.com>
---
Changes in v2:
- Split the PLL lock fix from the timeout and the error returns
- Handle HCLK_EMMC in get_rate, read gclk_rate before the switch
- Add patches 4 to 6
- Link to v1: https://patch.msgid.link/20261221-rk3128-clk-v1-0-78efd49b3acf@gmail.com

---
Krzysztof Sokołowski (6):
      clk: rockchip: rk3128: wait for the PLL lock bit to be set
      clk: rockchip: rk3128: time out if a PLL does not lock
      clk: rockchip: rk3128: handle the SD card clock IDs
      clk: rockchip: rk3036: wait for the PLL lock bit to be set
      clk: rockchip: rk322x: wait for the PLL lock bit to be set
      clk: rockchip: rv1108: wait for the PLL lock bit to be set

 drivers/clk/rockchip/clk_rk3036.c |  2 +-
 drivers/clk/rockchip/clk_rk3128.c | 37 ++++++++++++++++++++++++++++---------
 drivers/clk/rockchip/clk_rk322x.c |  2 +-
 drivers/clk/rockchip/clk_rv1108.c |  2 +-
 4 files changed, 31 insertions(+), 12 deletions(-)
---
base-commit: 901903cd41243df6d3c0a724cfe50d504e87ec3b
change-id: 20261221-rk3128-clk-741436a82275

Best regards,
--  
Krzysztof Sokołowski <krzysiek.sokolowski@gmail.com>

