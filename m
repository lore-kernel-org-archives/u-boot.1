Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA95B606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 03:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qE0uv+0F;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=GEPEHDKM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8C0A2605D1;
	Fri, 11 Dec 2026 03:04:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Asqiamn6iEDX; Fri, 11 Dec 2026 03:04:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D45F860616
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796958260;
	b=iZKFPDIfPpQyQHefaCMaOR+uZfKnC0ZiJrfZhiYr8PZhyPHAbHc++G3tdDm9MomPw7QC
	 uF7mFONnHOQCqrsBlPDyIQJRQP4N4sDDRX7waQQzlazErCdZnWHTFqlR18zqdCw2XXQa6
	 hpYcqHHxOCSTS4dVHcL+/0+xP3uPOqfbvpRX2WPeqEPWCCcnrQOmq9IwaG56ld1/xW7ng
	 v8fF3hsQOrLDVCVDPdae7xkgfC00nyOr0Z1FZCeJKdlVw09d74CvPXniyhgwmoZMh1Yji
	 gaSM456EOE/SjZB+Oi2RP44wmxFkGOWIY+XzeCg9Ny9wu3Wp5nR2Y7umD7EtT3oGEkA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796958260;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=v5GNGKt7x/ZpF4IHbHudHV35usEJTe8QOLjWtuzeNGc=;
	b=c7inlHIoqoQ5vMJI+a11Z+AS0H3WGaNGXGbyvomYEQYqiV6R+OPlOClSMEii3Twwcz11
	 onJAsWdyD3LN1mza7af/7hDBTFtMt7CDtINgKx40zkWzZfH9U95aw5SPwN3XSDZpVZqp2
	 VK8LZSOjeTA+iIR5DdfndFo02rUiWDjLb3oRDzi0kqwkWZokFScyUOqQXoXnkmxunH5Jm
	 yN1MipfWvZ1YEsx3ZoJwP8jnnz4RdvrICAojn/ML/cU1BzmhPAVOuR4Yx8naAyKoE3QIj
	 mg/MsJSsQXIjabQsav9JILfSKmlujiGozqV2D7KSgqWKDZ4LYGduw89Iqexf4Fd+pYQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=GEPEHDKM;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796958259;
	bh=v5GNGKt7x/ZpF4IHbHudHV35usEJTe8QOLjWtuzeNGc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qE0uv+0F9UT92tvL8JGx8bLUf8eir4f8qYtGh30Mxu7uOTbcSGQALr3+hVM7mtaw+
	 Dbo8cr58tpPQwp/0RnVSAcGYWgYa0M70q8T1RnK3g2Y5vCAgXZ6uO38oxXQcogwOFA
	 elH2yNrNOxKdsegpYGSSJ4q0a/T8oO8TVgy5uX+u79JqgIV7zF/DSoauLLSH+jI2K/
	 RWxT+EuV3EyjcvT8D1hGIOSNRZ2dcC8AIg81VvcRFByp9u0uzP2osip8z7jDAF/sU3
	 MD35K+4pDdpGFEPJfz9qXWzj8kt2OhXo5SCKicDqtRvuzokZ3AZXS5eFH+BJKN10Vn
	 gFauacNBDBMgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D45F860616;
	Fri, 11 Dec 2026 03:04:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E40B2426
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:04:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D336F60616
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:04:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MRKE4i-HZ2H9 for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 03:04:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1176B605D1
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::122b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::122b; helo=mail-dl1-x122b.google.com;
 envelope-from=leo.liang@sifive.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256
 header.s=google header.b=GEPEHDKM
Received: from mail-dl1-x122b.google.com (mail-dl1-x122b.google.com
 [IPv6:2607:f8b0:4864:20::122b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1176B605D1
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 03:04:16 +0000 (UTC)
Received: by mail-dl1-x122b.google.com with SMTP id
 a92af1059eb24-1a2af4c8d00so1112877c88.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 19:04:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796958255; x=1797563055;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=v5GNGKt7x/ZpF4IHbHudHV35usEJTe8QOLjWtuzeNGc=;
 b=GEPEHDKM1rGn44T5faVt9RaFrvrBsEEF1UhvSPyNzyInPnFdky8JIEmnNvBYE7gK9N
 4uungm7Ggi6DqRcdQq3Xn0c4j704Dl/3wcbMxy0U1s5QZWVPNiwbQsjl8jxvOk7f3hFO
 jmWut9l7IhrPFmfr/nWYk4FL4+2AmZv9Y3LvaIYyCx2+f/HrC0BtNJHL1y6NtN2344bw
 w7H6eqnxgWKFR3hbSpnzjB1QYtvWLED59PB/EPcm3iCSRXDiN0nmMq3Fgr67cjgy0xV/
 kbbuJzChPsmUvHpa0Gw2An3LgfKML2nAGdpHaNKBNc6GBIai1i5eotYkgAYGKZ4hlphX
 iKLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796958255; x=1797563055;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=v5GNGKt7x/ZpF4IHbHudHV35usEJTe8QOLjWtuzeNGc=;
 b=lqYJKYRg7uPGSTbXnc1sYS1EJ65f80XfmQQekzLyd0eOp+eA/XK13+HGPQT9dlTEoG
 bwXhcUs4NcF/TPgQZIS/33mpLu83g7Zt92EDBt1yyDcv4Q2gowS5ScPJHuHTkMH7x69d
 ng6qz+I3ZQ3V4InDi1goPBOtWLE7GBwA3b/ZNSjH/DP3dvV06+2qnvpr4kHJXncrNc9s
 RwDv8dpMXLOvadz1ff+Eyhc2NsSFS4CPaM2Dfu6HDImbtyeJPuDV9QlNpropsOJyvq3o
 NJVlPiNoDUxg3dC60vJysY0WZACQoVc9pEjVKXPp4flKXcO4q+zlCE3EkoAGLkjdrhxA
 qFBA==
X-Gm-Message-State: APuU4Z8qjos+vetc6RiwhB+4N3QJPK/iwUNEVoGhYr42r50tOUfuQYKO
 cW0b2yyg0tSugsltwr/Us4/HYucSL3WeEBJ52FmLC7CBShRfs91o53t8U1uqmEdahv1LNhcFKY6
 YX5onkxUx6+t/Xm5csHnZ37q7Qk/zYwIT66rpdG94BTj91G5zI78X6HBoTQbsm0mWyyCBIMXIQL
 0iGTCKVmguiPyzQzwh3Lv/7d9Nqfk/iLe76kTr6AajTiqtjUdsicYIAkaQ
X-Gm-Gg: AZFdTZfjalbhR1SwirBZ8pHP9Oo35wr7VLV6mmVc/O2oZNEWV9rYrKz/xf+U9BJbCxe
 SVbCsgKv9eVNgOkmr1l7DBFqRFdlPgDTM3v2ECXOMW8ZPE1VCKM50ldXSJcp+FSgH8z4813oCQD
 0P7+K9EAUheCeyCrJtSxfDjYD2YYJ8xHUxOtzgOaWhAbW0jV0GSebkXWrpCiH/hp15KwJeLAxvB
 ViFu3+qEIqNeavXemgCRVAG/RI1ZTaZLadMDSfNYPa4YrMWOar1xHEbPCX983yRYyZdpnuQPt7G
 o/OW7MRIJZv5R/BfGAGXnJ72IusOQJtfb1u0rWLhhGycJYrzol6AsMW/UPlHKCpWN7QjM3tN1yX
 d5lVKEVc+xOIrPipCsC+0dFetNFOGLiupsrQjHCaOeRVjXQyCitm0odZWgyRSmeq3v7TQ99+IEs
 8dJfOtlX5gz6M9jRNA3AJJ/8jA8v/mjGdyfccqotn1xDmaUHR/23XPtdQm5fk7yIHBDcU5DXBhA
 rsjsBHeOPD63bKWBZnOmsZ+5OEuCE4A60qinUof3XFIcYa+7Dp1hmtOclP+SBIWqOtQqxRSaTP2
 mxiW01dFA1O3BVHcqcNjSTqNBmQTO2geYBXRkdjuPNJy
X-Received: by 2002:a05:7022:b052:10b0:1af:d88f:fc51 with SMTP id
 a92af1059eb24-1b614dca3f8mr1264896c88.30.1796958254977; 
 Thu, 10 Dec 2026 19:04:14 -0800 (PST)
Received: from sw08.internal.sifive.com ([4.53.31.132])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b618bef6fcsm877875c88.5.2026.12.10.19.04.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 19:04:14 -0800 (PST)
From: Leo Yu-Chi Liang <leo.liang@sifive.com>
To: u-boot@lists.u-boot-project.org,
	Dave Klotz <DaveWK225@protonmail.com>
Cc: Leo Yu-Chi Liang <leo.liang@sifive.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Yixun Lan <dlan@kernel.org>,
 Tom Rini <trini@konsulko.com>, Eric Chung <eric.chung@riscstar.com>
Subject: Re: [PATCH 0/7] phy: spacemit: k1: fix the PCIe and combo PHY driver
Date: Thu, 10 Dec 2026 19:04:06 -0800
Message-ID: <179689878624.2819196.10259071941468438766.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1790975597.git.DaveWK225@protonmail.com>
References: <cover.1790975597.git.DaveWK225@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 02 Oct 2026 21:29:45 +0000, Dave Klotz wrote:
> Fixes for the K1 PCIe/combo PHY driver from "phy: spacemit: add K1
> PCIe/USB3 combo PHY driver", bringing it in line with the Linux driver:
> 
> - enable refclk and take the PHY out of reset at probe, using the clock
>   and reset the binding names, instead of fetching them unused;
> - calibrate the termination values the way Linux does, without starting
>   port A's PLL in PCIe mode, and put port A back as it was afterwards;
> - clear the termination fields before writing them, set EN_RTERM, set
>   CLKSEL on every lane, and update the PLL control registers with
>   read-modify-write instead of overwriting them;
> - add a power_on op that brings the combo PHY up in USB 3 mode (select,
>   test control, timer adjust, SSC, PLL lock wait). Switching the select
>   bit alone leaves the PLL unlocked and the xHCI reset never completes.
> 
> [...]

Applied to u-boot-riscv/riscv-fixes-for-next, thanks!

[1/7] phy: spacemit: k1: enable refclk and deassert the PHY reset at probe
      commit: a6121992dc149321708b9a69d5a5283eb6e1bbc0
[2/7] phy: spacemit: k1: don't start the combo PHY PLL to calibrate
      commit: e015961bc53f4ceb6aa633b5beca6900897b6737
[3/7] phy: spacemit: k1: restore port A state after calibration
      commit: eaab61565daa4b4e590ebda9f281eb0bd55990ec
[4/7] phy: spacemit: k1: program the termination fields properly
      commit: 5d9c691588073c8a3471d6607d28ce7bb955fc3a
[5/7] phy: spacemit: k1: set CLKSEL on every lane
      commit: 55e93a0dee399294a91339951d53011fbd8b50b5
[6/7] phy: spacemit: k1: don't overwrite whole PLL control registers
      commit: f9c1e18407274561ad632259d7fb1b9f4f9ee23d
[7/7] phy: spacemit: k1: power on the combo PHY in USB 3 mode
      commit: dbee35c2ee749736caa5f4f7f8c0843080d700c3

Best regards,
-- 
Leo Yu-Chi Liang <leo.liang@sifive.com>
