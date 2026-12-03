Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 456FC606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Tw5bXd10;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=pWFweaah
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 00BD98661F;
	Thu,  3 Dec 2026 17:19:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pOChUuc1-zvt; Thu,  3 Dec 2026 17:19:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D4A988660A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318357;
	b=k+M6urfOO/Ioq0ROMFuP0WoIzyIPsjeYzkAd0vQKw1/qJ0sR1sP6zHxT+7NLqE4hFzhA
	 Td4z+agpYixCjTfqF3byRASlg4o7PVx4DyDXwtKM6oC2S+3P0z8rftTNYARd2lTsXRqqE
	 dPvEjyl3HAXEUB/d+DFBmOHIFl2jHK2YNACXXqGpnCAr4PrhGv1uszcF7w3LeJ9+Pacwo
	 /kB46+6SmuuM4tvjcN+onf224FwtVePFGUjb/P/9xsmEoRHutneqP8ROTtpA3U18AZzZU
	 TMyVwhkGS+jAr4/fAOlyycezSUx8o9oIyzWexVR1Q/HIGBjeNfXnq9wDk6+JzimtZnA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318357;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ntKC6dJY3Igaxaq0V+DQVsWi53QN22kCXLsx6X+S1PQ=;
	b=pzE5HkCnnZORlo/5vqmDbnSRK9g7KM8Rk+ovmQYXE6OhUg9pUIIg7nVl09R0PrkzsCsm
	 zULHWtmeM3LrZ74EOZ/rWhsQTUhs4SEos2/QX61342jrAQmiXvlAZzacm+vyduTogTG8g
	 ExqIraHOf3LIQBkjrTTGuQBCuoJ/DPicN9ffUPnDVj+Yr+URZsodUBL1DFF5ctKLSqlmw
	 j7uh3Y7uwTGG3dVEH6cgSrAINdQZFnDFujkJs3PnD1+u/J2lnHoWCwb/KjCNCCinT4Ues
	 aScUarVRsdFYQL6vfDvRlf/0Saak97j5E4b18WhwTCVn3Ks5mw0/05RngcG3cCc/Z/w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318357;
	bh=ntKC6dJY3Igaxaq0V+DQVsWi53QN22kCXLsx6X+S1PQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Tw5bXd10S0YM9nsI+rA3SzT/qewJ0UUYRkTd//01MX+rcbKgFifv7fGgbl3epsIyL
	 NeKITowR0lz+oJ82JB5FpkhR9/Sa1KEc0KOwpMI5Xq34HTXcFqc13COduw0xEGBt1A
	 6aYJwTJELGb7uD4+AVBQkjQzXrvX52caHp6yfFM646DTvA9LHirEdzgdJ3OIeP7gjx
	 CnnIeUkWussgA/C065f6JmHkZcKvcnZATZB1/c+qI3RDe7phhV9ZhV+QqFmk5WKHBW
	 dIOnxKomoT49qkP8kcc9jJ6jOoXLdPtkmcBVUFCgNlFeRNkBp2GwaPOnRoIEWYP/EN
	 hmUkGVs6nzOXg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D4A988660A;
	Thu,  3 Dec 2026 17:19:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 561AA2FF
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 478D3612EC
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nUKZUSIC_mXG for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 34281612C5
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=pWFweaah
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 34281612C5
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:08 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so62288f8f.3
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318347; x=1796923147;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ntKC6dJY3Igaxaq0V+DQVsWi53QN22kCXLsx6X+S1PQ=;
 b=pWFweaahHSGrvTSRRRQC7jhOjfHeLKXDOGzQNKBRvcX+X1gk6Av4KTFsqr5xuRIrk+
 Uhz0W46SY4Ji8Rcv/jfb93ShcAIivxhuqEczZTkPnI1AKVvY5MW4k5nd3BETMRE9ebHI
 /3VFs8nqYUoC+j1sO14wuhEPbsKBlbKS2YOlM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318347; x=1796923147;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ntKC6dJY3Igaxaq0V+DQVsWi53QN22kCXLsx6X+S1PQ=;
 b=oJ5pq4+fHUtSWaNKIO2xFH5lX4m+92e4SR5Q02SXcXvZsBfHVz9nDj88pUrqEZtJ2y
 4s+X8mVRRqudzHmeh7mFzbUml8cKLD2ayENt0K3XcO6A9L5rQhynD13HZ7h5polbm3F0
 SPkvbdapP3wSvSiBU++UbxToUj0rm91Kppv2jVi3YQ7a2LeysPFyEc3CQBxM7rnxWWA0
 VnECsFCuvu6RHG9TKxqIh340U+K6UzIXKjm33d2wvw2tda5iq9UXkjvq42N5csyAgW3c
 Ul37xXzNru7KxuAyC4ucxfB0NgFz2r6+XzNGSWkoTTNNg+iyAzoyM3qCD2QEmx1bGiER
 55SQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHqoi8IPSbcDKtEwh4x2t9IDeBppGKDCn5uoshIeGFdmniACcM9ANtWIoJv/boaT9UrQXvvK2A=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/JyQWVxg67v5etKwyKmoqX7e8kZI1IqmvijvkLR6KmFvgD/TQ8
 rHRi4NvPdSRm3aCSnDjDDvUydKsdqRmgOPFS0k5TG0+JKotpVOI64+XxT+Ib1R+u9WQ=
X-Gm-Gg: AZFdTZfQY3St1PlAPjFPUChK6MlQMF7SR9gKrO4+ICLXWJORfUqSRToA4IyYZGoaQzd
 o69iIrAihpEaVqkXGHAZShF1oBve0ogsRji+OoIzAH5HwZhgnZ0O5gKFXPrfPiUBxLxJUKKrXwt
 WYjL7jOFeqwb2be1eNr88G+CH8Sn/O23wN6pdCRHIPFgpU/nlQ9uvJ/VQwOlKcRyPOYBxCIBsIc
 sYrr2WHz1VH6vJyupE/mg05Tp8SmzLB5klzqVqpAURQVdQAv1RzeEUw0++dQ50C9LoIs/YcUgmU
 5AACgTfGc1cYYq6Nqc1HsJ6wrymccO9rDXWQsmpzkT/VdeSc3siE0oyaHXW1gaYN9iATyo36g9I
 b/dG0UJKQ9Z8YkIt5y2yBJsLuAOjFwq5SKhnQoh6XdGeS6MrzVpnZKdE1JOeAmdmVgiFcXNLXnZ
 0WyoiH53ngxXfDt0SNzqb46899EBss1erw8wT7fLDsOGG83NCrsZrcn6UZpih3/8GxM7jdpk3H9
 eFeAUyzFlV4/Y/5wj/WmdftwcFZYDenecQoWsK4VU1bXWBz9C57WnMM8qddJaF07NjBiOmG0ThT
 H/pi59ZKIAHWOewwT5/OlVLKIszxCcUvpUpdwOM3ij3sJFTrestIp8NNfkDMTyHv4uauBSbeHW+
 46SkxT6nxgMkmIFsOTn0xFqhMtY/aurots7+hmZsIC48JIQXNyU+g4DSlVIpWwoRxiBsVxO5hxt
 +Ie5puE9mo4JaJZUKTqKV3HMKI8Bw=
X-Received: by 2002:a05:6000:1a8f:b0:499:978:251a with SMTP id
 ffacd0b85a97d-4abb5db73d6mr88744332f8f.54.1796318346981; 
 Thu, 03 Dec 2026 09:19:06 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.19.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:06 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Sumit Garg <sumit.garg@kernel.org>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org (open list)
Subject: [PATCH v4 04/29] arm64: dts: st: add SDMMC2 support on stm32mp25
Date: Thu,  3 Dec 2026 18:17:49 +0100
Message-ID: <20261203171852.62649-5-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
References: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SDMMC2 controller supports SD cards, eMMC memories and SDIO devices.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Link: https://lore.kernel.org/r/20260820091652.43541-5-dario.binacchi@amarulasolutions.com
Signed-off-by: Alexandre Torgue <alexandre.torgue@foss.st.com>

[ upstream commit: 513410ae43bc77b240091eecf3cdeb6eb5b6b83d ]

(cherry picked from commit e7e96ebb4e18e0041a6674b0382730dbdc845838)
---

(no changes since v1)

 dts/upstream/src/arm64/st/stm32mp251.dtsi | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/dts/upstream/src/arm64/st/stm32mp251.dtsi b/dts/upstream/src/arm64/st/stm32mp251.dtsi
index ae36d703532c..44938c036e30 100644
--- a/dts/upstream/src/arm64/st/stm32mp251.dtsi
+++ b/dts/upstream/src/arm64/st/stm32mp251.dtsi
@@ -1668,6 +1668,22 @@
 				status = "disabled";
 			};
 
+			sdmmc2: mmc@48230000 {
+				compatible = "st,stm32mp25-sdmmc2", "arm,pl18x", "arm,primecell";
+				arm,primecell-periphid = <0x00353180>;
+				reg = <0x48230000 0x400>, <0x44230800 0x8>;
+				interrupts = <GIC_SPI 197 IRQ_TYPE_LEVEL_HIGH>;
+				clocks = <&rcc CK_KER_SDMMC2>;
+				clock-names = "apb_pclk";
+				resets = <&rcc SDMMC2_R>;
+				cap-sd-highspeed;
+				cap-mmc-highspeed;
+				max-frequency = <120000000>;
+				access-controllers = <&rifsc 77>;
+				power-domains = <&CLUSTER_PD>;
+				status = "disabled";
+			};
+
 			ethernet1: ethernet@482c0000 {
 				compatible = "st,stm32mp25-dwmac", "snps,dwmac-5.20";
 				reg = <0x482c0000 0x4000>;
-- 
2.43.0

