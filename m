Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E91606A31A
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 22:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SxUd8UEp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kc+LwfsW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4568B4076A;
	Mon, 30 Nov 2026 22:02:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xjwoM71yofWQ; Mon, 30 Nov 2026 22:02:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 94A9140752
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796076138;
	b=c47NnQAJEQuzSduW/UUGVB2jQHaPpe2NYl4JPBS+0ytdH6Ii5pqRJI+Ye39/ltI8DYNE
	 Bf+R5TMIEYiW2Jf6Tx9kmGIIvmQwCy/kW2vxGsDtjhgdzqgkIjAoBU22qKCVWKM1c6Yu7
	 irG0jHuBFSYY0HJ6TRWvO9789XA3AjlLaOTgXtd3JS+pmufPeqbn10++GyiEuzCYm2eQ0
	 //pArlLMdlxl/oMCKVtvKzZAhSi43Xz1bbK05cCiO4pPOqYdrgg9tb3BExU25sGp/1qqC
	 7G7APhw+ERTjZ/hxhM0fLEsc8cmfnkCSdxlUMnJ9ZEj13RqfvesEHuXG/ZFRIlwH+KA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796076138;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=F8VCUBqLdY0ugVGLFjsqJk3Sq0rpBZ0sTiOT0CyDgRs=;
	b=PSZzGzo0CxtfOJYAjTh5uzbiXrl48FDpamw1ARIe5CgaqUVw+PCyquBHwudcvrJcIHxv
	 cM2C6EIomymeYfe3y5eBfiyw6RaNhBH+foaNLUFgaHAjy7WwratijoF6uPnTlVBTmufpQ
	 EkjVJ2TPM9U9/UUxBj5D7PrX64UkdPvd/QmS0J/gsRgWW3WDqqxYkDqHJ993HQ9XyiONY
	 SwbkcmnSdN5wzeqQOLZCLZLl9goFQhLO7wlY6xFhrdODbdyRHXmkuIXbWcZZiKAM/bKxr
	 vYZvaOHG70Dpt/vRdCiJTL2sbIDljd4ozyapBjR1RM2xuynnMSbiuMXUy9yo0lEydNA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796076138;
	bh=F8VCUBqLdY0ugVGLFjsqJk3Sq0rpBZ0sTiOT0CyDgRs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=SxUd8UEpBdUrrfgSednaOBYQf2+SA8sg3P+Lq5pkjFDr3kanzEeeOr0J6Dyoea5S7
	 eRJpY4uyk1RfzpzKD3lHCtMTanUFwje6bSYEDuwJhJJolBvUn04XZaFlwgl0XhewGz
	 RhFdlNfrITVjqgsPEBdIreMgfXWByKwHPVOLz+blI1DexwIFqeDR1kK7mDDqlu1aZ7
	 FfiQ9gjMqiSCKFnH/CUmHEWSLK9oDExL4SUeC6S+YgKEyOSvID/ZGvxgmJc9sJeDIG
	 klGS/1sr6m5DZLV/CeRfE6elP/89AprioqjKnPisM0Fx/odTyEVXBAQUh4YmIL0x0n
	 J/9K1owvNIApA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 94A9140752;
	Mon, 30 Nov 2026 22:02:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 117C3712
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 22:02:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EBB0360790
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 22:02:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id igS9yvDS8ZAL for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 22:02:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1FFE9607B9
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+iav.iav.lv@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=kc+LwfsW
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1FFE9607B9
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 22:02:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 69D3A44DEB;
 Mon, 30 Nov 2026 22:02:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id AC2CF1F000C1;
 Mon, 30 Nov 2026 22:02:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796076134;
 bh=F8VCUBqLdY0ugVGLFjsqJk3Sq0rpBZ0sTiOT0CyDgRs=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=kc+LwfsW9GNGfGhSNnf4FQhviPxTs4oFKHN0yCEzuVDkEm/Ab5Y+vcs2bDSlMtLPj
 17mn15T4/rhiMdM0rAdt648a8WZAkVXXt6u0UsOAlwtBn2TEr1T340NXZmJ6BdWVF1
 srad8wv8zvX5SF3coMDDJ3TPjwGn6rcIh+RNupzrQ0q/uTxw9tYfeZbd5L9IKOwK4g
 Ww73M+h5mkmbuE0J6mrBUqMLHqL0rlf5dUNjvAVWkRiTd5ngK/jdQaBpiyLmwlDVin
 MsYhnfb7ZRrHaLrgmucCyQpwugYnk+7KzTYRDFwFNAtrXTLx4yS17sHSrg6bCub/mG
 mj7oCB02GwAjA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 6DF754EA54;
 Mon, 30 Nov 2026 22:01:58 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Mon, 30 Nov 2026 22:01:49 +0000
Subject: [PATCH 5/5] arm: dts: meson-g12b-odroid-n2-u-boot: use DDR52 on
 the eMMC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-n2-emmc-adj-ddr52-v1-5-95dbefeda608@iav.lv>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1780; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=0tLEoRxvK3I2/Teiryj6y9n+hSzTLaIMu+wb4XX+ROY=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNm8n0LcCycvfnzi0opTrTvNTF3P7N7l9a5tWusujUd2z
 61sOHh8O0pZGMS4GGTFFFkmHNK4lbHk6l9/D/MHMHNYmUCGMHBxCsBELhsy/DOdpqg8p/u2+sUj
 l26yZDYkdL+7LXCB5eQlzcc7OfccqkxmZPh6gvuurXySxJIeyfcS85UfcBunmp733dit/vlOA/e
 pOewA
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

Set "u-boot,mmc-ddr52" on the eMMC controller of ODROID-N2 and N2+.

In DDR52 the module clock is 100 MHz, clock divider 10. With ADJ_EN set
the failing ADJ_DELAY values are 0 on N2 with Kingston Y29128, 9 on N2
with SanDisk SDW32G and 8..9 on N2+ with SDW32G, so the delay of 4 fits
this mode too. Debug builds setting CFG_DDR and doubling the module
clock, with ADJ_DELAY 4, selected 8-bit DDR52 on all 20 cold boots of
four board and module pairs, N2+ with SDW32G and N2 with Kingston Y29256,
Y29128 and SDW32G, with no read or write errors.

Tested as in "arm: dts: meson-g12b-odroid-n2-u-boot: resample the eMMC
input", with CLOCK = 0x24a:

- N2, SanDisk SDW32G, 3 cold boots: "MMC DDR52 (52MHz)", 8-bit DDR;
  9 of 9 reads, 3 of 3 writes.
- N2+, Kingston Y29256, 2 warm resets: "MMC DDR52 (52MHz)", 8-bit DDR;
  6 of 6 reads, 2 of 2 writes.

The microSD of the N2+ (SanDisk SN256) with the same image runs in "SD
High Speed (50MHz)", 4-bit: 6 of 6 reads, 2 of 2 writes; ADJUST of its
controller reads 0.

On N2 with SDW32G a read of 256 MiB plus crc32 takes 13.8 s at 24 MHz in
the Armbian build of U-Boot v2026.07, 7.5 s in 8-bit high speed mode at
50 MHz and 4.9 s in 8-bit DDR52.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
 arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi b/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi
index d1da59563ed..915dfd9f05b 100644
--- a/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi
+++ b/arch/arm/dts/meson-g12b-odroid-n2-u-boot.dtsi
@@ -15,4 +15,5 @@
 /* The driver does not tune the input resampling, use a fixed delay */
 &sd_emmc_c {
 	amlogic,adj-delay = <4>;
+	u-boot,mmc-ddr52;
 };

-- 
2.43.0


