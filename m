Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FEB2606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 02:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=i+JPxX6B;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVzPSYZ0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DFFE4811DB;
	Wed,  9 Dec 2026 02:18:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IgVs6IrGqe8v; Wed,  9 Dec 2026 02:18:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AEFB9810B5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796782677;
	b=JoFx5A+yMjH4byO+KnAdJtUBj4Wx++Uk5ImcmoTGZVz7T3ieBVSoorPsLHlDhGt3BLgf
	 XfCTdQmqvqOvYprLQ3Udc1RD2VoyWy7DyH8vBU2sCN1AMCLYdxrfM+O1fzdcnz6ibWFY/
	 JeGEsuRjaNr4QkRmns4ay2RDQMN6IEQyMamee69IZ3IsfDX0yISW4nZQMuROLh6EsGDlr
	 9TOJ8ebQYGDJeHAVWIIAJMaeZPMrGMJ4ubzeR93x1oiftlE730khnmuL6GeXW8ExjR0x8
	 2dPpv4kyY9sPULd8ySX7PU0FHHAgSnfEQ+zl2WeoJFssHDFygRagoSRaohhykqMcbgA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796782677;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=M/XCGgNuq7wc/6Eph/TjeQ264lfJ7pjdJBM5p/J2DPs=;
	b=gcivqnRRyaKdK2A/1yXkWp5BbCuns3RvQogDmUFe6P/3RtTPPNBuyKZywsthCjsdR8am
	 uo9lQy1TgrF8T9V/BRmhSxXI7XATI5Hax15i7RFS7Np7wudcqOCg3jD8qTFD27IRlZzOS
	 wzcYOAAHd5DeXDPzY7Qd00sNz+gEpx/zWUK/DTK4NlOtaZHJcuzN+YwSib43OQDlkL19X
	 AeOGpeMXmec3F6njqdLQblOJimZVnGlXejXFwu3lcr1IxRnNr0QTKf4J0QJdzzQRRu819
	 Aqm9s06cKN1GiCbd/dyYUJ63mr9Wa+YAYskFQBhdn6IOGp4r2v4xdo+w3S2y2aOGymQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796782677;
	bh=M/XCGgNuq7wc/6Eph/TjeQ264lfJ7pjdJBM5p/J2DPs=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=i+JPxX6BXT8xqU9XsKBBO00FdEw5Z1Ute0w3g7LXwlMO9kFIKIYSCVNL3B1zYjtbP
	 UVWzZct/rnAUP4B98wm9Lq6OHp0AOEEIEl4CFDrAuhj82bszgOPNE+9Jq5j31CbnJx
	 XGxl5KEdikx9houQtOWot+vuCUEnfUdlX8xbKbXctg2M1n7fIOSe9vUsAA6vKhTerd
	 xdDc0R9PmgSBPCsusBjOUvPD4NEjKy8goUueayZRXGBIa7xRb+ioNmBFiI2MkfHJ2G
	 ljeCIl5FI4KZZEq+vDbp3Jff9L7/3brDHiLInAFOotUgUCpEkEFvT375RB0HM2BK6J
	 +jTIFSV+Su5iw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AEFB9810B5;
	Wed,  9 Dec 2026 02:17:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 52C1C25C
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 19:02:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 37020606EA
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 19:02:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1Iesg80WAbr8 for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 19:02:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 844B6606E7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::333; helo=mail-ot1-x333.google.com;
 envelope-from=petedietl@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=DVzPSYZ0
Received: from mail-ot1-x333.google.com (mail-ot1-x333.google.com
 [IPv6:2607:f8b0:4864:20::333])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 844B6606E7
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 19:02:49 +0000 (UTC)
Received: by mail-ot1-x333.google.com with SMTP id
 46e09a7af769-864199c81d2so9720a34.0
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 11:02:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796756568; x=1797361368;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=M/XCGgNuq7wc/6Eph/TjeQ264lfJ7pjdJBM5p/J2DPs=;
 b=DVzPSYZ0eXn65q8d4m4jfBnUtES/dR5yRfPkE4F7bAccMnQhIR6On1JwdvjQKcJQPk
 Nd8swIDkDnxF7ZlgI14jNS1eNMBGXMXpdIlDypm7J/VkwIUNc1/jG6t7B1iZ78ZBi+hL
 ba7M0v/uAbP8Qq/WYEEeK2XP+BdH/dV4ESlEBpVmFoHiMpAoG9Yv4pfRdkiCAqZUiLnx
 BH/iqNUu2o6K6n0rtXtBpT0VCGQok80XVA6vPNengHeJDzsryZ2PcHYnpgKEd1RohXhO
 m9RPRJG4WNW8nh6c2f/XskxSDM9zbNnysp4llKQwDyMbgtxrfLyNoHSErk0IB5RVTj2p
 dI+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796756568; x=1797361368;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=M/XCGgNuq7wc/6Eph/TjeQ264lfJ7pjdJBM5p/J2DPs=;
 b=XiKGQOlqnR1odPqA5/y20xFNCLDGE9HWT9AVaYRhM+cQxhlqFdLf6n5JRa1VYkuiCX
 UgxRRRnoC8S6557ep6nze8X24zqsZl8in9QMnwkyQSLwaGSW+WTSGIkKi5xWb8LoGFIK
 V81FxmCfPb7YgMzGHIldkYy+hYfbDfMDOv65v0qrXOZm7B/EUU+HfdVpFdlw3J1o4+cf
 q3AEHl+eQ25U2miTUPtHIHUiaYpzBBUGNYVxZPpIpxblF6uaL32r5qfTtPgHXafOTK1d
 Hr1blwXOkd7+HsNBRUK9gUwWEmQO/mby3oiSpfMPF2fNp+l5XzlY7CsVSiZb1viNjJzt
 pfHQ==
X-Gm-Message-State: APuU4Z83B7YxKo3+FoJxUIxECUPHjmVsQqTgpawKrD0kLAf1+VUwdOjD
 t9BUOWjSza3J2HVjGVS8e8vbhrRWTlnzsFLmiHAjw+KrIDNzqmrII7mAPllny3VW
X-Gm-Gg: AZFdTZfg4qruzf65v2qOnnmWqSU9b8nwIZrNpGFfkBS5tB4yfbMw7a5g/KfyeHjPE+U
 vk95mSSi2AqnuvFyaqxj0UNEhlNlqHat0SLYoeKs6dXHClA1OJA1PeFc/KJui8KUndanTZiQkW8
 R5gCz599VsV67RMriSE8vOuG1PKTDVHlq716xN4Qmr/+fdBDCPu/rgvzwBcrVOddyKPC++ubSan
 Lx2QbjRUo8LpJPFt3UOt2mNyfiEIZXrm068qpwTA+H4L6OenDy0GDNIxaqhvQ2FaItUAD9ykMHz
 n9d5AKDZDds1zbAB/aAOgSryBFaRAfcp2N17kOrhCq/D4+P0LFeXoJQJs9839QBlTFFubIhfriw
 NlAceE7hLLcZeb8v18yB/ZApDsAZr99Vjkul1sk+34fkdVAcJ5xdjefx/HweFqPSo1PBG6/XN12
 Yd+v2l4J2CPNmb/NLfP1e7aam7kIJFasM8uLF3APV2zZHeMVvRxpeG8cWab3YNd6/HI1r2P7SV4
 JDk1kWFzfSc2Y1cYBA675CC9huMWbLJDRhG4pGbUF1FLd0HCllncaO1NZW0ZwbB1qWRRENawBnm
 wBxB2nRTmWSRqhFAKBvfCvf1EF11xlcdyRtjOnvKMX7bg0C2XWBgVGDjRZ7rV9beBQTK3caWtU9
 Y/cFbR8ijTDdiWFatoMciZfSLJ4s+4rjK44jWJw==
X-Received: by 2002:a05:6830:7189:b0:862:c4ae:7fea with SMTP id
 46e09a7af769-8643c448915mr204417a34.17.1796756568158; 
 Tue, 08 Dec 2026 11:02:48 -0800 (PST)
Received: from pdietl-laptop-wwan.tail2c2307.ts.net ([24.173.47.234])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f81e76bdsm14386227a34.8.2026.12.08.11.02.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 11:02:47 -0800 (PST)
From: Pete Dietl <petedietl@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>,
 Chunfeng Yun <chunfeng.yun@mediatek.com>,
 Igor Belwon <igor.belwon@mentallysanemainliners.org>,
 David Lechner <dlechner@baylibre.com>,
 Julien Stephan <jstephan@baylibre.com>,
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>,
 Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Frank Wunderlich <frank-w@public-files.de>
Subject: [PATCH] arm: dts: mediatek: limit BPI-R3 eMMC to 26 MHz on a 4-bit bus
Date: Tue,  8 Dec 2026 13:02:43 -0600
Message-ID: <20261208190243.1025162-1-petedietl@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the BananaPi BPI-R3, mmc0 declares cap-mmc-highspeed and a 200 MHz
max-frequency, so U-Boot runs the eMMC in High Speed mode at 52 MHz.
mtk-sd applies no sample tuning below HS200, and on some boards reads at
52 MHz fail intermittently at every bus width ("mmc fail to send stop
cmd", then environment and GPT read errors). Because
mmc_select_mode_and_width() accepts a mode after a single EXT_CSD read,
most boots settle on 52 MHz and then fail to read the environment and
the kernel; boots whose check happens to fail fall back to 26 MHz and
are reliable. The 8-bit bus also fails that check on affected boards,
even at 26 MHz.

Cap mmc0 at 26 MHz on a 4-bit bus. On an affected board this took eMMC
boots from failing about two times in three to 20 of 20 soft resets and
10 of 10 power cycles. U-Boot moves only the environment and the kernel
image over the eMMC, so the slower bus costs well under a second per
boot. Linux is unaffected: it uses its own device tree and runs the eMMC
in HS200/HS400.

Signed-off-by: Pete Dietl <petedietl@gmail.com>
---
I prepared this patch with an AI assistant (Claude) and reviewed it
myself. The boot results above are from the same two-line change on
OpenWrt 24.10's U-Boot 2024.10 (an R3 with a Samsung 8GTF4R eMMC); the
node is unchanged on main.

🤖 Pete Dietl

 arch/arm/dts/mt7986a-bpi-r3-emmc.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/dts/mt7986a-bpi-r3-emmc.dts b/arch/arm/dts/mt7986a-bpi-r3-emmc.dts
index 4e2e5262f5..889b0ffb08 100644
--- a/arch/arm/dts/mt7986a-bpi-r3-emmc.dts
+++ b/arch/arm/dts/mt7986a-bpi-r3-emmc.dts
@@ -21,8 +21,8 @@
 &mmc0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&mmc0_pins_default>;
-	bus-width = <8>;
-	max-frequency = <200000000>;
+	bus-width = <4>;
+	max-frequency = <26000000>;
 	cap-mmc-highspeed;
 	cap-mmc-hw-reset;
 	vmmc-supply = <&reg_3p3v>;
-- 
2.53.0

