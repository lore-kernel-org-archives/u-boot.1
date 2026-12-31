Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 031E7606A31F
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 01:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gNI48pH9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwdhVxi1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D1EE580C13;
	Fri,  1 Jan 2027 01:46:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E3OylZ8AVAXN; Fri,  1 Jan 2027 01:46:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3ACB380C46
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798767990;
	b=hOJhOnIFjM/S0gyUdDAYm74g4AUiHB/wuvvgjfUWHrP7Yb9T9fQg4FF21o2/EopyTnzF
	 A3Iy0VZVTc4pF3nD+Gvv/XDibvatIxx8d4xpcurWFQDPVBIzhWO3o2mCXEbh9v1Wnh5iM
	 jXEKq7AWnBn8solE7Y/PElKRQhzlbjcEbdIq/XGlq9WegYnsjCwLv74EuBm5DUL/V+q0c
	 WqZOUIgqHHq6tND6kwO62/bFnxLmc8qq8gzzijnA2OqYRlXXC1Jhvwl2pPr4jhN7G+VGT
	 OxdJNAnyI4P/eqjO0USCeI1AOYipqJNESapnkLm4VBeGY9Q9JLzH+aabR81oeoyxDjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798767990;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=gpPhgdKDe/jhrAiDGzfBK2aas5Euis7cqGMIdm9d70g=;
	b=UqTNc78Q+rlLafpehIsV09/Am64ZalwfldB68WmigslUCuzTNPEhfegElZFGLzV62cGB
	 zSEAy1aa0rwuWFWtldpJMVZ20HTUwigRbZZBhITu/EeGCB7e+iAEW7Yh9lJbd78RqGZiA
	 x8vFq3JD6QPgxYOBaEgphgtrLP1RE0g7GBTiod6kZXflKd3/RuDEP7o3vh1ZObPbGXEMw
	 zG+csg6DjNflKXEAZX1UWH3BXiM4eHuTlsjLARTWjQmy78X+hKuXXEt+Gi1FUVH99OGqd
	 14o2kya9abikvnHqvo3GH3ejnSKDyxFmNeH2s4GoHd8EnS/PApf3LS/dwOoTyBfIzHQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798767990;
	bh=gpPhgdKDe/jhrAiDGzfBK2aas5Euis7cqGMIdm9d70g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=gNI48pH9uNyWjW/0TTJaoYfLHJ74wNOQhtY1URHPoLyZ5S0wuQLvSotgfne1G0idG
	 usqQLWYr89cX/7laJIbo0aqYJwkvGBbMBqwpvXRUiT5vNUCTNulbJqSSY31RIqebDI
	 CVvxV+N6H2mpCY2W/B/i1yD1pv6ZkSoYQS/Glq4UXMKH5Sjicq47hvlyrdO0MWbY43
	 VQSNJSkRO4p1yyjFPG1NsEQmiQNrOO8oFInlJ2AmpLTGHqt0XrbY7csYR5RDddKnYn
	 /X76vQRoaGM/+3sUmmK2Zw9GY1euT1zJymJzt33hMtkHrm/2ShpVLR89KzvzCiaN1m
	 Jt1QlL6M4f8EQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3ACB380C46;
	Fri,  1 Jan 2027 01:46:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C8DB13C4
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AE9154029F
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YftkK86tUURR for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 19:23:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 13C584024C
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=mwdhVxi1
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 13C584024C
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C02C540BCF;
 Thu, 31 Dec 2026 19:23:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 205601F000C4;
 Thu, 31 Dec 2026 19:23:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798744994;
 bh=gpPhgdKDe/jhrAiDGzfBK2aas5Euis7cqGMIdm9d70g=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=mwdhVxi19JlLAULueHQaifXT+TQl1Uo5/mvj+Kc3bR32fSbzT3Hllihjp5b0sMJnJ
 WtOJYRFQ2aankByDIgIWxdIC8/R/R/tdtW5cALlmn4gejVYEbfqy5+l5F3rlwBwvKK
 dhhSwBdPtA3lfT9OfPeWPCDcbcMmsakjzvYrWaWHqfQBnMtHaokABYeExuuCRFd7nE
 jlGFwCCFHPiOMiq8XAOiEyEtV6qkNs/pSMfpoDc0xRWDBjfUGhpfMPhOxED1Vn26pC
 F6j3uOp9tpJbde1SFIc0hIKp57d3jC3m6g8HVqDFamkuJGaegG2dSB6EpGArXY4/qn
 grKIipaOj1+bg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A7A9A54EA2;
 Thu, 31 Dec 2026 19:23:13 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Thu, 31 Dec 2026 20:23:14 +0100
Subject: [PATCH v3 09/14] configs: pinephone-pro-rk3399: enable the
 watchdog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-b4-pinephone-pro-defconfig-v3-9-6695bcd44f80@protonmail.com>
References: <20261231-b4-pinephone-pro-defconfig-v3-0-6695bcd44f80@protonmail.com>
In-Reply-To: <20261231-b4-pinephone-pro-defconfig-v3-0-6695bcd44f80@protonmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Simon Glass <sjg@chromium.org>, 
 Philipp Tomsich <philipp.tomsich@vrull.eu>, 
 Kever Yang <kever.yang@rock-chips.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Peter Robinson <pbrobinson@gmail.com>, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Ondrej Jirman <megi@xff.cz>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, 
 David Heidelberg <david@ixit.cz>, Rudraksha Gupta <guptarud@gmail.com>, 
 Lukasz Majewski <lukma@nabladev.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798744990; l=689;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=jd72zVRRGYIq2dbP2PfvjlK2rpmZW9NutQYRWUV+tZo=;
 b=3wazV75ZIcyl1egFBbnxqC9N0znVGUjwwy/h+VlzWC5KNlU51Mnu8fpNq0mq+grp14e8ryWCT
 e8hX3cBeBzaC6mwd4blYsHH/oGDj5czHfAhNToYoTUYp4ywXy0fx+2m
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Fri, 01 Jan 2027 01:46:08 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: petr.hodina@protonmail.com
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

Enable the watchdog uclass so that the board is reset if U-Boot hangs,
as there is no serial console to see it on the phone.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 configs/pinephone-pro-rk3399_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/pinephone-pro-rk3399_defconfig b/configs/pinephone-pro-rk3399_defconfig
index f58914bfdc4..9f6251650ba 100644
--- a/configs/pinephone-pro-rk3399_defconfig
+++ b/configs/pinephone-pro-rk3399_defconfig
@@ -90,4 +90,5 @@ CONFIG_DISPLAY_ROCKCHIP_DW_MIPI=y
 CONFIG_VIDEO_LCD_HIMAX_HX8394=y
 CONFIG_MIPI_DPHY_HELPERS=y
 CONFIG_VIDEO_BRIDGE=y
+CONFIG_WDT=y
 CONFIG_ERRNO_STR=y

-- 
2.56.1


