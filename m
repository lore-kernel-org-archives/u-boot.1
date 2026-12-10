Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B40606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 02:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ByBC63R+;
	dkim=pass (2048-bit key, unprotected) header.d=praqsys-net.20260707.gappssmtp.com header.i=@praqsys-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ryIfyz+n
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 62D9740B67;
	Thu, 10 Dec 2026 02:06:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bgmbv6K2zYPo; Thu, 10 Dec 2026 02:06:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7657E40B70
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796868364;
	b=BhlDugeu4dPfrOWy2JYABkawabNOKg+Zu9IspQvTklA8v1Wz7/hGOF+EyctVnW5G1kbW
	 HFrajnfif1OlG17JdszKVdwLN0oxdDHbmUZNf/ZaDKmeUJ2uY1tsD/9s5+iHxOf05cU2w
	 p0ZYEzIKLXB0thBI/IBIVrLX3L4tE0XtFQJoBPXGc2P7AgpoFp4tPyWiU473Tug+fE29O
	 t+pF+szl7tvqW2Fl5B9iwPaPwYxh30aqHFO6sottMr9WVaeqF02mvUJO59DwEGQ96icHh
	 OWwDBwbPO0MLFkmiSbUEJlDJVHE5huAz7mYl3mQyvSwURjWpgD6DLK90EdMgYjk10RA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796868364;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XQx3ryCHbvg+IYawXVJzGGYFbPNtOWCqZT+pfCzaCk4=;
	b=Nu4SF35n82OkuLwIct5mIYcmkvpwEn5IgjU7OFXHPlctZF68lfXCXcwSyJ7QUqBr5aha
	 jpnbfC3yZwBOYTBKu+HkCOIlJw95wOrzOICAFLoZu2o0wrwtFm0tRFTlolxWjwWOlZGlZ
	 +6TnrmDJcg+VvmAGgF8tP4kV1XvkhT+1kPDHT4ks4BDqbswv+4mnsRyU34U/Nm6Mh0Pih
	 HE6b+pI8gCEthawEiZwa3wXxlsZhSbTfHoQbup/86yPvKITUmBrXW0ASsl4OHO7NASo9r
	 6b4bPcXRhzTa7ocx3QSxC/nkeJ2AQ8axgdSAHM9BLseBqxOt4iAfAbZJItDFhufabLg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796868364;
	bh=XQx3ryCHbvg+IYawXVJzGGYFbPNtOWCqZT+pfCzaCk4=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ByBC63R+6mX8zmVP5m8WEF/GGJ/FEeE3gb+ITIr305yla6A9wkB+/G+Fp/g6Uj1Br
	 C/cqAxHhZLAEoahqoe9gHhZyNcQKoUVI8Eky4k9R4JIT5yhei7LuloUpYhxCzQG9Zz
	 7aut+0E1LURV6UimLPCEra4QN3eR1n6Lbh5mAU0jBqqUdvwExlliVSnynXT02Ulut7
	 qW1vB6EQdmMAMeEMjds9THG/Z0quuJZqJixt26pL51LYsQ4NAhLGvmnJcw0Zg9d0m7
	 cvl+CI2chy2FcYydicY+KEKK4h92H7ouhxiVhAxmF8SM0f1+5PxY1QDePZauPbuw2y
	 NLzoE5iNsaEXg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7657E40B70;
	Thu, 10 Dec 2026 02:06:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5B13A2FF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 01:41:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4035383B6A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 01:41:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ssODYc4TstF0 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 01:41:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 423EC83B67
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::102c"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::102c; helo=mail-pj1-x102c.google.com;
 envelope-from=chris@praqsys.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=praqsys.net
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=praqsys-net.20260707.gappssmtp.com
 header.i=@praqsys-net.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=ryIfyz+n
Received: from mail-pj1-x102c.google.com (mail-pj1-x102c.google.com
 [IPv6:2607:f8b0:4864:20::102c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 423EC83B67
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 01:41:04 +0000 (UTC)
Received: by mail-pj1-x102c.google.com with SMTP id
 98e67ed59e1d1-3b59eb092f9so451267a91.1
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 17:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=praqsys-net.20260707.gappssmtp.com; s=20260707; t=1796866864; x=1797471664;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=XQx3ryCHbvg+IYawXVJzGGYFbPNtOWCqZT+pfCzaCk4=;
 b=ryIfyz+n9vawYXEGrIrG98onGCwg2Nb56k/1ZwWBP4afljowOPhN4hB3qaxapD4sX4
 zPH94REK3xiU7GbZ143MfcRChiyaJJKApNpVfryjEBKUmPYT/3PENPBiuyWr63dvTIFd
 fifFKSkCrrN79+rzkudeK+E7HddJ7YN/0UiaMigW2gxV/YR2/c4BfFeZlpeRwzqj6DRG
 3glncT7xmWKCINkCgRSxhW20PB1gEXMGRMFPycmO0eQfoIGPS3HYsOFLJvzafPjfskek
 QJZJjjfkKbXaeuu6W7Z2m3t0r5IvI00D1Zm41TTIw4qVvz6ERSqt2Hbd/D6ihhsIuKKc
 j/Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796866864; x=1797471664;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XQx3ryCHbvg+IYawXVJzGGYFbPNtOWCqZT+pfCzaCk4=;
 b=JPAy/r3t1oVt2Dj0MQL7hYiEZITHx4mEGNzOVEcU0dnu/eXd42c77Y2uFuuFCoGhXt
 /oib2m3xnbntcgc+WYeKCwPKtwKc9ozjDrpctRRD9oLqa1KVVN/HodmbkH8xqfKl99UR
 +F5m+rPYVPtglJCpkwBuyVpaKOP1Tn9pfeNZ4uMq7sJQjIzj8vCi5ABf6hvxk/XZD9GJ
 8gii/JjixTtY6KkQByZoWVI9K3bSjxVgOlNCb6t8Jf/uNfwfl840sS7VMczA6uLtx8/1
 3ghlWO+XWq98IMlqe5XEKMYqP4JUPYbglYB2IwhBcwU2Jlo7kYLYfW7y/hcDWDYXBkwU
 1omQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFM04DCbaJthbEntlxPBZuQTETba1L/yqxrOGHmPdi4uhvx+9nZGDXsG0Tk8FlLyZLGaG1DgSY=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uG2BEjBvhvzdHsus2s9rpNlC0LMoqUHfNJts+NJkfp28XYlGBmz
 5fgPVi7W4aMLG3/oaDeqJSXHo5o4Y3vCcSboQAehIEx8YgaXdjU20oPwAUY3YSTc+tn5
X-Gm-Gg: AZFdTZe5sEkdzsvcFgs23OJyaYsABiQxNOqyvtOnBeqtIjwYbItLpoZJFtRXXVcrZZe
 ahH5pjtEWelRl1B4M+VZS9rDeE1y2bAtGZsntnhzwda7xU7qnMTP+NfMg4bfld1hb/f7U1Rd/z5
 hwhd6oc43kSVowxJX/cmPqNHDMrn71b5l4o+zOfs0rOkg3uOo5ERaDWhZ0Ml7R7I9RLtxxjptLj
 k3EW8rHg2AmqN5vIcgk1+aJUquLrKTlyI+ePPZCLnvvQQeGgU1mfnseFlpP4zafTGhx++u4lbbS
 Lnmm8niulFVyu0TBECGMhfHRtVxaHjZs+pZh2W6z+1t9wQ21hb41WpOwGZLJaNstvrOShAb5kRZ
 5LDkSjXuYC6SG83Xw33EDIOtcScamOqlv7W+0xRyWa3ROU5d2u8FG7fZ9pXDoMqySw5B368w94Y
 Ajgf+y3gtmaakHYtR8RiO54Ql+9Zmf8yZaEvvyea+ITAk+z5KOV4pKwNjEcj/JpNIlB5VEa61Ch
 xVo4hCIDsSRZG2UQoDERblFRIMoA52xCfKoYFq987w/f7PBVUDzhxfCgPvO3S4Uaj+Xf/EB2Dmt
 NAiq0o9wT6uHg+1em34rJR5htGWG16fAy32UuGM=
X-Received: by 2002:a17:90b:4c46:b0:3a4:b509:88bd with SMTP id
 98e67ed59e1d1-3b89ce2177bmr739745a91.2.1796866864091; 
 Wed, 09 Dec 2026 17:41:04 -0800 (PST)
Received: from malchior.. ([79.127.233.140]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b89f5f7155sm701643a91.0.2026.12.09.17.41.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 17:41:03 -0800 (PST)
From: Chris Slothouber <chris@praqsys.net>
To: Quentin Schulz <u-boot@0leil.net>
Cc: Chris Slothouber <chris@praqsys.net>, Tom Rini <trini@konsulko.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 0/2] rockchip: rk3328: Make the watchdog recover the board
Date: Wed,  9 Dec 2026 17:37:31 -0800
Message-Id: <20261210013733.576688-1-chris@praqsys.net>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 10 Dec 2026 02:05:55 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On RK3328 the hardware watchdog doesn't bring a hung board back, for
two reasons that these patches fix:

1. The watchdog (and the TSADC) trigger a second global reset by
   default, which keeps the GRF and the GPIOs as the OS left them. On a
   ROC-RK3328-CC booting from SD, the board stayed dark after each
   watchdog reset until it was power cycled. Patch 1 selects the first
   global reset, as PX30 and RK3399 already do.

2. U-Boot never starts the watchdog on RK3328, even with
   CONFIG_WATCHDOG_AUTOSTART: the clock driver has no rate for
   PCLK_WDT, so the designware driver's probe fails. Patch 2 adds the
   rate (pclk_bus). The designware driver's handling of -ENOSYS from
   clk_enable(), needed as well, is already in master.

The same problem on RK3566/RK3568 is addressed by Andreas Zdziarstek's
series "rockchip: odroid-m1/m1s/rk3566 watchdog support" (v5, July 2026),
where the same SD boot failure after a watchdog reset came up for PX30
as well. Patch 1 here does for RK3328 what commit 4b564460023a did for
PX30.

Tested on a ROC-RK3328-CC (2 GiB) from SD with both changes applied to
v2026.01; the details are in each patch.

Chris Slothouber (2):
  rockchip: rk3328: Make WDT and TSADC trigger a first global reset
  clk: rockchip: rk3328: Add the PCLK_WDT rate

 arch/arm/mach-rockchip/rk3328/rk3328.c | 14 ++++++++++++++
 drivers/clk/rockchip/clk_rk3328.c      | 26 ++++++++++++++++++++++++++
 2 files changed, 40 insertions(+)

-- 
2.39.5

