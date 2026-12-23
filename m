Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7EE3606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 13:44:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=D+S6+KTN;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DaTmiUJJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 69D8560B4F;
	Wed, 23 Dec 2026 13:44:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fg-8zbWJH4jN; Wed, 23 Dec 2026 13:44:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7681860B4A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798033445;
	b=a8O1IsyAVxKMLdQXM6t70tPzjb7XVNPIJuWJ0DR/kPKwpuacattEcpnh8gcS/U1DCugU
	 kGXIc2n8v5nK/EVQXirHZeQ3SnSvLz/6sYZNjVf2L05THILdpx4q+TWeulTgbJ40abA4Y
	 yyMagSUr/qDw2eJKid9+VkeHX/P2sCgtPMBjRbr+lnVkLGSV2tjH/U89S1Iw0PHKSQJ2M
	 OrQzxRGE9egHgDrSAZ4rHwbJjNxRg8KnV5eE5ih8fzHAuklsCk7MgSk0pPVhtDz/4/5dx
	 8WsAJ1eDeVrgwG0mLxOi41ILrYlxvH8+mTaKqTSxGqw63Wvf2nmabfNPZqv8fSQP4Bg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798033445;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=X1yFBk5sJBzQ60pxlspSbjTJbaCIxmQ3wyynX2YC8VQ=;
	b=n5aacxZ6LQf6vTysOqt7pVYryYNlRSApP77B0aawBncRRexIDYGZm0MLYQ4tTtQsSZM+
	 8a9qgaEcmvoNYbmWOo22e4y1SKMXq6hss/XtXtnhlp2FcvFBMb1uuDgWCQFlvAbmfgoL/
	 LATNcWyHpRVQNJONgDWy9xEUz087cHyxI9YjkJDfLTKvi60ldOIIGa5Ag5yX4y41ZDCQZ
	 FS4+G3x8dTMmhHUEWjwwIQWjjCZaRXfbMTR1/KGr1ycQQvzKy3cTIE7+Mct9RD5IoJ/M/
	 ZRNWx+EPK3tIeP6nJ0RsBfUDCdT2MUNiuHojgvbtcHpmNORiQD3FbafuDJIew3JJPXA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798033445;
	bh=X1yFBk5sJBzQ60pxlspSbjTJbaCIxmQ3wyynX2YC8VQ=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=D+S6+KTNeuO3jL6GZQ3hQq0pH23/4CiCgFTNN7t7KVXkahEe5tiiHOYtJ5quy1T2P
	 mTqUfl54Wgg8+e0d7xJcrduU2OafcbiQvgDI2rF9AjMwQU+HMahCVCGT0KKBKIr5Jm
	 wG9wZiPB5RWka0yCRoDLNWbIqfU+nvgbOQ1CXoBVGd411RgSVFih3eTo3+PFkf3qdO
	 vFMpwvVCgkXMTg1TQuvf0jIK7VO79GI5pp9zyTYY8HCWd0GKgfvbQwz1yhRFLHW8Cg
	 CDyZ3Q/kd/all9Wt3qSJLKle6/1awKjPeVK5jUl4pOlu6HEiI4eYUncqIL5PLteJ8E
	 ofap4WdggxAlg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7681860B4A;
	Wed, 23 Dec 2026 13:44:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D3ECD1A6
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:38:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B9DFB401B9
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:38:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aDHc3rVhilUj for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 11:38:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8E53B40120
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::52f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::52f; helo=mail-pg1-x52f.google.com;
 envelope-from=jjc@jclark.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=jclark-com.20260707.gappssmtp.com
 header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=DaTmiUJJ
Received: from mail-pg1-x52f.google.com (mail-pg1-x52f.google.com
 [IPv6:2607:f8b0:4864:20::52f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8E53B40120
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:38:48 +0000 (UTC)
Received: by mail-pg1-x52f.google.com with SMTP id
 41be03b00d2f7-ce1b6a65227so811575a12.1
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 03:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1798025928; x=1798630728;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=X1yFBk5sJBzQ60pxlspSbjTJbaCIxmQ3wyynX2YC8VQ=;
 b=DaTmiUJJETWD0JovIFjiO6mt+EDvnsYkZ5QR1mayc+1xfmCFwozh4jk4l4FL3NUToC
 hD8zFIRF8LCplFw/tSqeB4iEtyKaT5DZgwHxAeUEi0No//68YiQju6jUIDobE39MChVB
 gPiuA60FHa3JAMLiPY0xRW1AbuB7r6+/ii4TJNRAt4nhHLJ6ReOvjZVPYOrtZ46+lqjM
 KJCZD1rGSRL7QFZzvZ/IfL5NI2A7bslMSiTIhw2yE573MUpo9HM1wtXi7kEUBUQrKG/e
 2CSHvDAv+sa2b573TX08D6KePv/MFLjMZLOgqHc55dWiV7O4YO9T2JKBUENIVt51fKUE
 iOWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798025928; x=1798630728;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=X1yFBk5sJBzQ60pxlspSbjTJbaCIxmQ3wyynX2YC8VQ=;
 b=N2V24Jv0mUo9+NDaLVaXokp0cmfmu2rwTfomL2oFgh5eoTFENla+EOze+GgRDk/2va
 BTlYlQNEKzi7CMnFYgCCAAxpGX+txoT1D5owKTfjUDQx/uQ8sDkNL0rxh4nFrGZYdpf5
 eEIEFCslUKaBIwqlZK3ljwlsK+hJxT+4fzBGrxtAtLj/i7hZ4FpUeRexX0NkXNhG9Ufr
 VAMcqMqd2YPhghf+glvw9DHizphNu7//cLrkPkV17DliirbGC90qbA5zxHsmbItJ1toG
 q2YpUkjlTx3IDpeNlwB4JCT433QNhYnhNA7vM27ocmAbesLjO1Eym5f53zDaKImRC3AO
 w1rA==
X-Forwarded-Encrypted: i=1;
 AL+hErE5ZGRGC9RcuTM0Cl0OSaXcCFaU9Mlqp7s9qqNaiKTUxanIEoIkwKvnxd9hNNg8e1uKgkRSbqg=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHGmT8uvBBOgmNuE16SXDHvq1uMG6YaC2MX2yxm3kqX7o8YrYwY
 9acSzZXy9VED1rzQOSU+GXNn4iaK2AIwwaqerVyyGXD0XsrbqHZYvxEsmg/3r9GTjDj9ZjbmQf1
 ysI8=
X-Gm-Gg: AZFdTZeEUrLnmxGlI5if9eYSQbfJ+MGUsrvC3h9J/toy7nX+Ta8jz377CM97Y+2RXv1
 uaKX4jZE1WKJ3yIoa8RzM9REnRBHJBAN6WxhhsWjq1ea37Q68rAXjrtzbWmLEc5Lgy+fihs2PK2
 dg7Y701fgfowcVq0BJe+6JlB1iJ8LZ0PjGsCIinrax2MDhHXOs8i7D7r0MZApGpVfTrFa+vRYMx
 iF7M0SLabATtX9wJvVdtcOe2v0EktSNA7jpdk1bmZazRZoZ8eO5RG7cbfopJMErvYqiUkGT4J5N
 ndn2F4xy5wOTwcAsx74D+dnsWO2/f3QOc98LmO2JVnpHmEbza9aOU/95GzE3U2MSACD5keMZjMD
 wITogp0yo2rOHLJEWmwElGtJTTDIjzyS2gzPwwP4nlmhARPS7M83fhVcKKWB5lthL7GBgVfBwN4
 iMgwxIOQL6yU1FRiKDvyW0NKkg+VrGrFz2XTfwXqR40bG2Kz/tfa+wWrdPqD7NXJbnCXLgSnj6d
 ssEqpfkrmEFORhQwtnFP9XxVb/BJEY5QTkR8FS0pnD84QNgQoG1hk5HqZk+3bRqommfUW1x6edS
 WW2VzVT2pTrraq89UknMhw0DZZiqJcEQGQaELU7Uo/ovAhIeDZRjxXxpknvWnK75h4JyLqyUkh5
 LMHpR5Kowz8b/ECxf1Sh9M9EiWIFoDDyJ7R96Kg==
X-Received: by 2002:a17:90a:38a5:b0:3bb:c083:e817 with SMTP id
 98e67ed59e1d1-3bbc083eae3mr3150882a91.50.1798025927965; 
 Wed, 23 Dec 2026 03:38:47 -0800 (PST)
Received: from cantal.lan ([58.136.75.69]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6b23d1esm22218222a91.9.2026.12.23.03.38.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 03:38:47 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH] arm: dts: socfpga: Fix the DE25-Nano SD DLL register selection
Date: Wed, 23 Dec 2026 18:38:43 +0700
Message-ID: <20261223113843.2638781-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 13:44:01 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a DE25-Nano with an MSSD0 SDHC card, U-Boot proper fails to
initialise the card at default speed. The last command issued is ACMD51
(SEND_SCR), before the switch to high speed. Terasic's 2025.01 SPL in
flash uses the older ComboPHY settings and loads U-Boot from the same
card.

The ComboPHY settings removed by commit eb367367301c ("arm: dts:
socfpga: agilex5: Upgrade SDHCI controller from SD4HC to SD6HC") set
DLL bypass, phase detector selection 2 and start point 254 in the
master register (0x00a000fe), with all four slave delays zero. The
SD6HC conversion put 0x00a000fe in the slave register instead, setting
the read and write data strobe delays to 254 and 160.

Use the master property instead and leave the slave at its default of
zero for SD default speed and SDR12. The Agilex 3 and Agilex 5 SoCDK
device trees carry the same slave override and are left unchanged
because only the DE25-Nano was tested.

Tested on a DE25-Nano with the same card in place: alternating the
slave value between 0x00a000fe and zero made "mmc rescan 0" fail both
times at 0x00a000fe and succeed both times at zero, and a build with
this fix booted Fedora from the card.

Fixes: 25cc8807d93c ("arm: dts: socfpga: Add Terasic DE-25 Nano Board Support")
Signed-off-by: James Clark <jjc@jclark.com>
---
 arch/arm/dts/socfpga_agilex5_de25_nano-u-boot.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/dts/socfpga_agilex5_de25_nano-u-boot.dtsi b/arch/arm/dts/socfpga_agilex5_de25_nano-u-boot.dtsi
index d6b7add..fadfa7a 100644
--- a/arch/arm/dts/socfpga_agilex5_de25_nano-u-boot.dtsi
+++ b/arch/arm/dts/socfpga_agilex5_de25_nano-u-boot.dtsi
@@ -75,7 +75,7 @@
 	/* SD card default speed (DS) and UHS-I SDR12 mode timing configuration */
 	cdns,phy-dqs-timing-delay-sd-ds = <0x00780000>;
 	cdns,phy-gate-lpbk-ctrl-delay-sd-ds = <0x81a40040>;
-	cdns,phy-dll-slave-ctrl-sd-ds = <0x00a000fe>;
+	cdns,phy-dll-master-ctrl-sd-ds = <0x00a000fe>;
 	cdns,phy-dq-timing-delay-sd-ds = <0x28000001>;
 	/* SD card high speed and UHS-I SDR25 mode timing configuration */
 	cdns,phy-dqs-timing-delay-sd-hs = <0x780001>;
-- 
2.56.1

