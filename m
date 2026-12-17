Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B5F4606A32A
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 00:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AsGlCBPr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WE0/UCtx
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7464B60B4E;
	Thu, 17 Dec 2026 00:38:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id So_t37AXap3L; Thu, 17 Dec 2026 00:38:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B93BA60B42
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797467885;
	b=ry1kzcqF2XZSzNe5UlwWtJYi5fepsUjjf13R92O7iQfQYjDwsBG+KpgIuVo9Le6j0gUB
	 ykDLALqYjqFqAFYANqOlzWTswMr2dQ+lhCngB9x06EyMgmdQmH4Tj92B4cvJIy3aJcnHp
	 Xt/vyPrjtODsSqbTlZv6wVGBrczx2nlgvM81RFRB1Y4TSrfBm1/4rx09bqz2NTDoIRvk/
	 rJ4kBGPWYli6uPC+Pmvsrs9xeDkNkmMnhqSERv1BoZeJ+C7RScrRy2KsSAYAzfCFEba3K
	 h2S3kWwN2pWMgCZVzWTh6hk/LUSnhP7SF7pIG2QbP8ZdMy+IHcqv0GEJtly2+28/57g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797467885;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=L5ZdkQmsg+3ZbtsOq40FP6Q0UwIWIw4GySK6MCYzShs=;
	b=s9UCSmDEgUyjrVnTpSYaCOnO3Y91LvSymRSlU8ILb5APy0UvvaNGwgrQmF0UybTashq2
	 ctGu+Cj2EJIOLmFC1TcHDM5ajnYLydoL+6TFrazIGuwk+2bGsb6FJSwVPpuz09frsMYkN
	 aD8DMkfPhNQ4t14cnvgAfzfJkbAf4Ejoj6skGb3bL3M7q2srSMiXpXE6awh2q4+whD25L
	 77kfEAv/2OGqT/OoPy5wHIiCfrTXa6b7cwcyaj+wGYhEeKO/OnJJbVC8BCUFcyLOQYpDv
	 rA0mcmiBerp1U5Hl4TETVXTwJnwT9F2e8pALlIk4oaoh+vOkf6KofY0gY0FxfZp7dVQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797467885;
	bh=L5ZdkQmsg+3ZbtsOq40FP6Q0UwIWIw4GySK6MCYzShs=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=AsGlCBPrznLS0J4LrA4hRiiJ+dSusry5QCWRekvNivZ3KhY2F9+2W6XwifVqiTql5
	 FYtCYZ+tJQXNBlASj6+e6CdR3cNHZci/DU2g9Dxu1M8vanEW3wKN2jrQ8ngy4ZaGgy
	 faoky9ln3BlHD3JaOysT4j4k0OuhaYydfSSCA9alOfrop4XaKiUjZq0QcQaHGBWxQD
	 Or0iLvsXFdcTSi5EwVR8OPOm+QtgmxdVEgO6HuCaGFcEoChKvcpwfDNQL+/UNuLcvF
	 IrK9UDx/FErcsyYQQTzlaf4lMioKVFnFYTxr+3arC8fSifBq+tQvVKv0E30+bxk9r0
	 XTq99kMIjodag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B93BA60B42;
	Thu, 17 Dec 2026 00:38:05 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1797A1BF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 00:38:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 14CDC81F09
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 00:38:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U760KI2OfSVA for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 00:38:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5140B81F07
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=linusw@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=WE0/UCtx
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5140B81F07
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 00:38:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4B12E60A78;
 Thu, 17 Dec 2026 00:38:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5D5F1F01564;
 Thu, 17 Dec 2026 00:37:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797467880;
 bh=L5ZdkQmsg+3ZbtsOq40FP6Q0UwIWIw4GySK6MCYzShs=;
 h=From:Date:Subject:To:Cc;
 b=WE0/UCtxTFWJzaOM/OOjWyNcCYAR+cG/4Q7cVAg27r4iS+WxgLssaysjOj826M+B7
 L0kTj5j5m1UG9x5RtMiAo5/49jHHA25KETFzoqnX/ysbVodpMNraRbt93rCXakKRtr
 hH98MVfhS1GyjP9lkSR5vybgFZ16dX61T29+Bxs/nu/zhwLQhvFrOLdF6sS17Msq1c
 zQjKZs1dQGKUVmXEJC6ku0BlBQjEFdn73lfB9xjKXHVzK30gP4cWgQu0z7WU2/PnCy
 AUi7oaB+XDlO6Y5GqUq/bdHLWeEnRKbVCw+zjk5MUVxuO6Z/UdyTFbSf0k2jDYL1+4
 Gg8jOJ/cxMXbQ==
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 17 Dec 2026 01:37:56 +0100
Subject: [PATCH] configs: stemmy: Disable the ARM32 GRUB workaround
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-stemmy-no-grub-workaround-v1-1-2929209acd2a@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQ6CMBAF0KtM/ppJbJVqehXjosiAE0NrpqAYw
 t1NfAd4G6qYSkWkDSZvrVoyIrmGcH+kPAprj0jwBx+cd2eus0zTl3Ph0ZaOP8WeycqSez6lyxD
 csQ2hTWgIL5NB1/99ve37D7UzPx5rAAAA
X-Change-ID: 20261217-stemmy-no-grub-workaround-4a8f6135665a
To: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Stefan Hansson <newbyte@postmarketos.org>, 
 Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.16.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Stemmy boots via systemd-boot and does not need compatibility with
GRUB versions older than 2.04. Disable the workaround so that EFI
ExitBootServices() leaves the caches enabled instead of calling
cleanup_before_linux().

Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 configs/stemmy_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/stemmy_defconfig b/configs/stemmy_defconfig
index 982eeab391c0..b34a8c8c7190 100644
--- a/configs/stemmy_defconfig
+++ b/configs/stemmy_defconfig
@@ -14,6 +14,7 @@ CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x100000
 CONFIG_DEFAULT_DEVICE_TREE="st/ste-ux500-samsung-janice"
 CONFIG_SYS_BOOTM_LEN=0x4000000
 CONFIG_SYS_LOAD_ADDR=0x100000
+# CONFIG_EFI_GRUB_ARM32_WORKAROUND is not set
 CONFIG_BOOTSTD_FULL=y
 CONFIG_OF_BOARD_SETUP=y
 CONFIG_BOOTCOMMAND="bootflow scan -lbG"

---
base-commit: 00dd4c4c380bb1826d1cba5a3fb3d8c93d3d750e
change-id: 20261217-stemmy-no-grub-workaround-4a8f6135665a

Best regards,
--  
Linus Walleij <linusw@kernel.org>

