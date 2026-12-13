Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C4A606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 11:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EBK3l52S
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B289780F75;
	Sun, 13 Dec 2026 11:10:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mOPCY4I2xQ_Y; Sun, 13 Dec 2026 11:10:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F312580F6C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797160220;
	b=HuXCdVAAXXgOaEsPAHSp3nQOhhFy44NKcp/l3omSaNtjMTuxYZa0QtQc8mYVp8ZBgGFj
	 OGl62Uc41NV9sib6WANAxj/EAPRXOBryng8dmbhKxvzEJXhiZOkbLFckyqQco6+GWt0WY
	 RSFeCww7CzhEm0EMO/JFO4muhNz6LPHps++2Q8fwJsLnAbr+mnJQsrH4y8CSWB8Lj5yk2
	 xbh9BahUtS81iJb7pNBu76a4RMEYOHPxXodC1hlYPGR0LQAsJx8BnLbTlQ9NzwUlqSKYb
	 CpVOPZnYlM5myQk28Ph9mwt5kar8ZIq4YQ1JTf20Rw+43S5k/P1/ADbg+wHVKX12fDQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797160220;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 From:To:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=ZohJSY4cPqgAFWWs8s/kB32ZRiR9ZkYlF9weeMEehLg=;
	b=KH4SOVljrqV1lPdDpin7XLaRZaojq5ANA8k9fE9iIH2+dlMfPSND6DoHNhnsWXv8uwUD
	 8V0trASl8OFh9wcl3D3VsADPejd1vMmTcCoZdPRRMIKvZ+uc/wPU0+7Q/QEeV42z49yPn
	 uX39L2cHCsVGtdk608jwMier9t1fCFGmBOmepKUwApDLvrubxHcQ9lgwpumPcyz6nguXp
	 50sjh51rNDPey87aUVwZbjMKhzdlPYpK/P1Yj0WD/FdIZSnreFq3jAh/O5IsqTNrmWPSV
	 NkuGQ914CUIIAE2Ppw9dj8xYfirlOOjAVykBG2eZ1VpkIPyWgEa4mgr+Vej/RyRpNsQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=none header.from=makrotopia.org;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797160220;
	bh=ZohJSY4cPqgAFWWs8s/kB32ZRiR9ZkYlF9weeMEehLg=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=EBK3l52S5bFLbmtWcYl6kF9CUAVMlL64B19emsItHqbx3Lt7QLE0IBtHxFLmRPD4X
	 F5zM+BOi2xaE050QmAC+E059MEQnTqdPjulgZ4OalE9b237iFa2TfvslEWyJ/vYyCZ
	 Dl0+k0h/lKWOW30jGrSnyDitwVBoN1pVLYs3SGDRFwjXd2wuyAIt977eh79suvOjN3
	 83Mc5oUJX/yaN6NdiQ//HIQTBqWnfk+F6Hdf0/JYJeK0QJBKwLUCvfVvhqLUjbUKp7
	 Cj3U7+lAokJ4Wpl2LJ3u9GuD08kWNaLMJunJFkqsD7EI8nnAOViR5U7MzulDfJcT1y
	 g6sqDZd7a471A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F312580F6C;
	Sun, 13 Dec 2026 11:10:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 49AC2372
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 11:10:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2DDFE80F6C
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 11:10:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UbZnMfWYYjZe for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 11:10:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D607C80F66
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a07:2ec0:3002::65"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a07:2ec0:3002::65;
 helo=pidgin.makrotopia.org; envelope-from=daniel@makrotopia.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=none (p=none dis=none)
 header.from=makrotopia.org
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org
 [IPv6:2a07:2ec0:3002::65])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D607C80F66
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 11:10:16 +0000 (UTC)
Received: from local by pidgin.makrotopia.org with esmtpsa
 (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768) (Exim 4.100.1)
 (envelope-from <daniel@makrotopia.org>) id 1xcfs1-0000000039s-2NHG;
 Sun, 13 Dec 2026 11:10:09 +0000
Date: Sun, 13 Dec 2026 11:10:07 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Stefan Roese <stefan.roese@mailbox.org>, Tom Rini <trini@konsulko.com>,
 Daniel Golle <daniel@makrotopia.org>, u-boot@lists.u-boot-project.org
Subject: [PATCH] watchdog: sunxi: clock the A523 watchdog from HOSC
Message-ID: <73cb895b88d10d92f891fcd158ed1b862c5d6c15.1797111541.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The A523 watchdog can count either the low-frequency oscillator or the
high-frequency oscillator divided internally, selected by bit 8 of its
CFG register. The driver leaves the bit at its reset value, LOSC, which
does not run before the operating system's RTC driver starts it, so the
watchdog started by U-Boot never expires. Select HOSC, which always
runs. The hardware scales its cycle counts with the source, so the
timeouts stay the same.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
 drivers/watchdog/sunxi_wdt.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/watchdog/sunxi_wdt.c b/drivers/watchdog/sunxi_wdt.c
index 467db5fe9bf..cfd0bca38c3 100644
--- a/drivers/watchdog/sunxi_wdt.c
+++ b/drivers/watchdog/sunxi_wdt.c
@@ -18,6 +18,8 @@
 
 #define WDT_MODE_EN		BIT(0)
 
+#define SUN55I_WDT_CFG_HOSC_SEL BIT(8)
+
 struct sunxi_wdt_reg {
 	u8 wdt_ctrl;
 	u8 wdt_cfg;
@@ -26,6 +28,7 @@ struct sunxi_wdt_reg {
 	u8 wdt_reset_mask;
 	u8 wdt_reset_val;
 	u32 wdt_key_val;
+	u32 wdt_hosc_sel;
 };
 
 struct sunxi_wdt_priv {
@@ -80,6 +83,7 @@ static int sunxi_wdt_start(struct udevice *dev, u64 timeout, ulong flags)
 	val = readl(base + regs->wdt_cfg);
 	val &= ~regs->wdt_reset_mask;
 	val |= regs->wdt_reset_val;
+	val |= regs->wdt_hosc_sel;
 	val |= regs->wdt_key_val;
 	writel(val, base + regs->wdt_cfg);
 
@@ -161,6 +165,7 @@ static const struct sunxi_wdt_reg sun55i_wdt_reg = {
 	.wdt_reset_mask		= 0x03,
 	.wdt_reset_val		= 0x01,
 	.wdt_key_val		= 0x16aa0000,
+	.wdt_hosc_sel		= SUN55I_WDT_CFG_HOSC_SEL,
 };
 
 static const struct udevice_id sunxi_wdt_ids[] = {

base-commit: 496cb67596cf83a0c75a9ccf138c6fb4069c730f
-- 
2.56.1
