Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269AF606A325
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 22:02:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=l/cIgBHk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rnb8HIJk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F36F7607B9;
	Mon, 30 Nov 2026 22:02:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K2k5cAEeX225; Mon, 30 Nov 2026 22:02:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4374B607BB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796076135;
	b=i6uwqVqSsfYqirB1aiofbTTtLvrtbjFAC8re7MicLTqIlww4EDFTxcZy6kRc8/E9jUkX
	 Q0Y8k25ilidHIcThLrOYH93ZI9S7SjmLvwXUznNuMl9eyiff6G74miBtTrKbtKX5AaHw9
	 wxtjcnhpkrJT0uOB5IYT1IeT9fJ3AXBTnWrIWWZzzvJv8yXXd2qtlisvE4+ATtsihKMo1
	 KmihYcplCvQFgLS7P/RzfoinvdYZEBql1l9BUzS93e7rcVP/8pnlA5MR7aXp4rI/dmM57
	 qb+7t4h1uPerLy6lQYNtpxuO7sM2rnOJ3h/sIISOINWHcPsh21JJFhL1ZWXSRnHC6ng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796076135;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=ZO7NhGx01a6cjCU/gvKZqKjQ5Ylp8OlECo2hkgcoUKk=;
	b=r/MsrtHK4gxR7UIWBRuO/y8Ql6lE/Ze4wga4XJsxijHmDTef08JIht2iSrAMfqMPftMB
	 bGVOvajOZTiFFWvvQbi9DbMSyTeIkExL+e/90A4E80N0YcaC08P5M/d5Ip+aQ+GiHzqvC
	 b+SRlVi5u8uMVA7yf8duQgGaaB6pu2XxIhHJiRHur0iR+0tFT3FVHTVOO2CmMByMBk8bo
	 iJ4pXXG8pVtVRFC2/Rkw5K96gM65i/5CpZ2+vVNcXgGtE3x5621hHLajvGbwAQUGwAZjo
	 Tz0p17Gn6jwCFy+6Rt89tjSnpNJpfQDJwzO6DtH5HZ2xpssXKIZzD/A9Gfs/pdITWfQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796076135;
	bh=ZO7NhGx01a6cjCU/gvKZqKjQ5Ylp8OlECo2hkgcoUKk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=l/cIgBHkiDTgwGbR80QYMtvaPn8IhJ3i8Hnn/3mNi92ig75wYsSAqunWoJdZvirOz
	 rWKDCwHivagLC30u3xy1scOc6pj4p1LHHPg2hteWvM+OloxtTX1gEZdLPKQxItCgi/
	 KmpnclDvjV6nSL5cChOHT3JqMHs482CqbfjpiP/eB0tAZt+S0PYOUA51zpN42BB1kz
	 52OMvLWgXb1Ak81zl8zIrnbsKjPkYai+0jNnCt8n3LTquWdtmw2DYau78GdJQzEL2Z
	 r1qX6irXXFGcm/3pknlXzb4gZZXznEblRgsTzFDI3XRWEw1OxVrZUWQ5pxl89kmS9/
	 U/d0GStZ2/dHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4374B607BB;
	Mon, 30 Nov 2026 22:02:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5F68749D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 22:02:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 514FC40334
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 22:02:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p75umjW_C0mB for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 22:02:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 832224032E
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=devnull+iav.iav.lv@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Rnb8HIJk
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 832224032E
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 22:02:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B15F7437AC;
 Mon, 30 Nov 2026 22:02:11 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 76E4D1F00898;
 Mon, 30 Nov 2026 22:01:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796076131;
 bh=ZO7NhGx01a6cjCU/gvKZqKjQ5Ylp8OlECo2hkgcoUKk=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=Rnb8HIJkSLERawB68EOIcXk3EWLWbX8ANnZ8oY6Vr0lk2E3Y4ykSloi13BE/9+GEF
 ejBR6cSb2FPSgBYtHssZxkzcA+pV+L0cKoSZV2/MdDHPcL1eolFIt3vyPjAu3zAcIt
 uoe/nNqustiOZgkAf4RR+c/3kOMNP0LGss8fg8QkAn5JHSyYyeyU4WJaWBG4W+wovT
 Y+wn9fiWLtPVJjlpp4zbIEhG6FYv0LwrnPd4Jj71coypZYVWWAEb0qub57TdQpjMC5
 CHn9b6iMUVZe2TNT8mzr4hNrhFphBcm3sWdJFNiHbrTuT8vkcd0Up/vW0TZ4h/sKk4
 ShihRX5p76hcg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 04D184EA48;
 Mon, 30 Nov 2026 22:01:58 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Mon, 30 Nov 2026 22:01:46 +0000
Subject: [PATCH 2/5] arm: dts: meson-g12b-odroid-n2-u-boot: resample the
 eMMC input
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-n2-emmc-adj-ddr52-v1-2-95dbefeda608@iav.lv>
References: <20261130-n2-emmc-adj-ddr52-v1-0-95dbefeda608@iav.lv>
In-Reply-To: <20261130-n2-emmc-adj-ddr52-v1-0-95dbefeda608@iav.lv>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Sean Anderson <sanderson@brivo.com>, u-boot-amlogic@groups.io, 
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, Nick Xie <nick@khadas.com>, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2660; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=Jg2VHqyDliYUTnvbuZ9Q6t0WCOh2DQU+HxjardxYxmc=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNm8n4LnHpy16tpMdxkH9jPc+TWzsh6vfME1zSNDcf8Jm
 Wl7jF597ihlYRDjYpAVU2SZcEjjVsaSq3/9PcwfwMxhZQIZwsDFKQAT+SnIyHBhtZBF01bjovio
 T1uWHYl+0xJxQaDq5JmLrz69T+K/33KEkeEn26vWeLPf/d9Zv8+9P8PTi7nhAt+M1wt3bRK6avd
 021pOAA==
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: iav@iav.lv
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

Since commit f7e3eaebd300 ("mmc: meson: Parse devicetree properties") the
max-frequency from the devicetree, 200 MHz for the ODROID-N2 eMMC,
replaces the 40 MHz limit of the driver, and high speed mode runs at
50 MHz. With core phase 180, TX phase 0 and ADJUST not written, at that
clock:

- N2+, Kingston Y29128: CRC errors in the 8-bit and 4-bit bus tests,
  fallback to 1 bit, multi-block reads fail there.
- N2, Kingston Y29128: about 120 of 121 boots passed on one day, 0 of 15
  reads of 256 MiB over 5 cold boots on another.
- N2, SanDisk SDW32G: reads and writes fail.

A clock phase does not fix all modes: on N2+ with SDW32G 8-bit high speed
mode needs TX phase = core phase + 90 degrees, and legacy mode reads fail
with that setting.

With ADJ_EN set, core phase 180 and TX phase 0, the failing ADJ_DELAY
values out of 0..19 in high speed mode (the clock divider at 50 MHz is
20) are 10 on N2 with Y29128 and with SDW32G, 9..10 on N2+ with SDW32G.
Set the delay to 4; it applies at all clock rates, including card
identification. Debug builds writing ADJUST = 0x00042000 (ADJ_EN,
ADJ_DELAY 4) passed 240 of 240 reads of 256 MiB and 80 of 80 writes of
16 MiB over 20 cold boots of four board and module pairs: N2+ with
SDW32G, N2 with Kingston Y29256, Y29128 and SDW32G.

Tested with this and the previous patch, started with "go" from an
Armbian build of U-Boot v2026.07. Reads are 256 MiB compared with a read
from that U-Boot, writes are 16 MiB read back, with CLOCK = 0x254 and
ADJUST = 0x00042000 on the eMMC each time:

- N2, SanDisk SDW32G, 3 cold boots: "MMC High Speed (52MHz)", 8-bit;
  9 of 9 reads, 3 of 3 writes.
- N2+, Kingston Y29256, 2 warm resets: "MMC High Speed (52MHz)", 8-bit;
  6 of 6 reads, 2 of 2 writes.

Linux runs these boards in HS200, and its resampling tuning sets ADJ_EN
with a delay of its own: 2 on N2 with Y29256, 0 on N2+ with SDW32G.

ODROID-N2 and N2+ run the same U-Boot build with this devicetree.

Fixes: f7e3eaebd300 ("mmc: meson: Parse devicetree properties")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi b/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi
index a92f9e9ff13..d1da59563ed 100644
--- a/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi
+++ b/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi
@@ -11,3 +11,8 @@
 	status = "okay";
 	vref-supply = <&vddao_1v8>;
 };
+
+/* The driver does not tune the input resampling, use a fixed delay */
+&sd_emmc_c {
+	amlogic,adj-delay = <4>;
+};

-- 
2.43.0


