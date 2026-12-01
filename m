Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A238D606A32A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 13:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gOjsrKlB;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=grLKN2Ow
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7DDAD4060F;
	Tue,  1 Dec 2026 13:15:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xm2B3UjnFMs4; Tue,  1 Dec 2026 13:15:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9A9CA40518
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796130918;
	b=cv/kkH5Xj9UIftGEx+oKXseo0Lf5AI/qLT+7AJTFOECpmCCg+cNTCGtNEeQojJkMdWyz
	 4RRJkMC89Rqbig9T7+JJXkG27kX4FrKR1PphqHqoQnJSlwUhnqHVu2YRu55SuTjEm+8Wu
	 vjgwbin71m+kzXkg1QLxXFwdJUYE+3pIBH52Xfbajl/N65gJXk4dko/MJNmL4XRNfKUKU
	 He/wOeFan8Z8PUo00ODQAFsII8rq6UnQE/KFbo+j13+UstOuZlqJWcOKxR5Rkq0JUCPL9
	 hgwR4NVn0/1NY4x5FwQzN60YjnQ8wv2pQ/itLaQzm92v7mQtghlNBrJM+IqTmWSSk6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796130918;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=OciudHYzHo+ikHT3F+4Van/opUmIiS4wrd3YoJYVYtE=;
	b=jpoGFsKM/t0+4CIZy0oZVl2lRJ/6oS/Tr/DLr8OJG2bY2yHC8YldtGYkaXJHzxRn8dGX
	 +8iB2OjLAQs7sHjZomu3+zoa5nnxt2rRxF8U83eoqnqJXzIjilSYuVREw/VIb+Solii2x
	 HH7Bech25fzmEuDyMya0/0o7N5tdB7EERNCPQp8R6nlFdHW1ekmlGlpjJHfEbP3MM1pnS
	 /wC7NkvpmYaIlY1FaFINM7nXHgpHudTIoluhIAzBi4KwUzqCK3aozNVj4wmaLbdxyXIBi
	 CW650dJjoFUI+rMo0kde9jamOISUcN00DTaFp8UzvY0DEvfhyHPAFDoeq8e6YBOYAbw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796130918;
	bh=OciudHYzHo+ikHT3F+4Van/opUmIiS4wrd3YoJYVYtE=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=gOjsrKlByUmhMSM8AY9vvKFPuXs6dOkCg4yK2dLeilBs5cC3Pyr340RW5RPxU6yAD
	 gfA7rFq/rrgrWM6LaLtmj44jNZTsMEvFGdLgG5O57V0MHCXM+omFncvwm5huqpQ6P6
	 ipdl2ifvcfypA/+1rDY+G8PtBbJTZAGugum1yRfU6HB5bd3EceEH9pUuDfy3RCldSY
	 I3nBftETmpaZWmI6q4hA0j6eWbGxL+vfsOFXhZwfXaZBLKVNPQKGWY8FPqI/DdZ7r8
	 GOhv43jL2gUgNiL3XgSpyLRDP1Noa/BnwAdTg6+1Ddf9TBxujNxS18/gQ30QmikvSi
	 +XJvTJsmkBOLg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9A9CA40518;
	Tue,  1 Dec 2026 13:15:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1CC0A373
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 12:00:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1ABA380F20
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 12:00:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lhfxm8e9Vo4a for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 12:00:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0710C80F7D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=46.19.12.180
X-Greylist: delayed 1801 seconds by postgrey-1.37 at util1.osuosl.org;
 Tue, 01 Dec 2026 12:00:06 UTC
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=norik.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=norik.com header.i=@norik.com header.a=rsa-sha256
 header.s=default header.b=grLKN2Ow
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=46.19.12.180;
 helo=cp2.siel.si; envelope-from=florijan.plohl@norik.com; receiver=<UNKNOWN> 
Received: from cp2.siel.si (cp2.siel.si [46.19.12.180])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0710C80F7D
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 12:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com; 
 s=default;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
 Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OciudHYzHo+ikHT3F+4Van/opUmIiS4wrd3YoJYVYtE=; b=grLKN2OwU4yzZv5Gv/ehlj2GWb
 skyHHhd/RFf5odzlvIa3r0co6RGnPCJn1SYG1cVgntx7qB1XIB+P6SzX0APGDKGn1kOPXOYMN4FF1
 hYMvIoxtx7o6bXqFgxR/WeG9rJbEj16dRM8ZskQHIlqVRQZBkMcmpym1J0nLR4hX3CBMfLGiuiQKb
 bBliaZq4+3TcdhnlH5EzfSwwqXCHvEXs3j106D54mCWFuomBKTFIgoBRjr+tFwDzdthK/STeHRSki
 IYvWU50hfcYj7PSCqs47GrzmE/r7IQ2a6u+SRb3SdkxKsOfAtLVZ2NzCnOCfsAhhsmn8lnwS3JsB5
 oNUeeIIw==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:53298
 helo=florijan-nb..)
 by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.100.2) (envelope-from <florijan.plohl@norik.com>)
 id 1xYM3c-00000008siT-3OOX; Tue, 01 Dec 2026 12:29:58 +0100
From: Florijan Plohl <florijan.plohl@norik.com>
To: Teresa Remmet <t.remmet@phytec.de>, Stefano Babic <sbabic@nabladev.com>,
 Fabio Estevam <festevam@gmail.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, Tom Rini <trini@konsulko.com>
Cc: upstream@lists.phytec.de,
	u-boot@lists.u-boot-project.org
Subject: [PATCH] configs: imx8mm-phygate-tauri-l: Enable USB Host support
Date: Tue,  1 Dec 2026 12:29:58 +0100
Message-ID: <20261201112958.1286852-1-florijan.plohl@norik.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse,
 please include it with any abuse report
X-AntiAbuse: Primary Hostname - cp2.siel.si
X-AntiAbuse: Original Domain - lists.u-boot-project.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - norik.com
X-Get-Message-Sender-Via: cp2.siel.si: authenticated_id:
 florijan.plohl@norik.com
X-Authenticated-Sender: cp2.siel.si: florijan.plohl@norik.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Mailman-Approved-At: Tue, 01 Dec 2026 13:15:07 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add USB Host support to load images from USB Stick on phyGATE-Tauri-L.

Signed-off-by: Florijan Plohl <florijan.plohl@norik.com>
---
 configs/imx8mm-phygate-tauri-l_defconfig | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/configs/imx8mm-phygate-tauri-l_defconfig b/configs/imx8mm-phygate-tauri-l_defconfig
index 83629e8897a..5d59db1401c 100644
--- a/configs/imx8mm-phygate-tauri-l_defconfig
+++ b/configs/imx8mm-phygate-tauri-l_defconfig
@@ -57,6 +57,7 @@ CONFIG_CMD_GPIO=y
 CONFIG_CMD_I2C=y
 CONFIG_CMD_MMC=y
 CONFIG_CMD_MMC_REG=y
+CONFIG_CMD_USB=y
 CONFIG_CMD_CACHE=y
 CONFIG_CMD_REGULATOR=y
 CONFIG_CMD_EXT4_WRITE=y
@@ -106,4 +107,6 @@ CONFIG_SYSRESET_PSCI=y
 CONFIG_SYSRESET_WATCHDOG=y
 CONFIG_TEE=y
 CONFIG_OPTEE=y
+CONFIG_USB=y
+CONFIG_USB_EHCI_HCD=y
 CONFIG_IMX_WATCHDOG=y
-- 
2.43.0

