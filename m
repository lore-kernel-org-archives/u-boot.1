Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6157606A31A
	for <u-boot@archiver.kernel.org>; Sun, 27 Dec 2026 07:11:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SU2qUx98;
	dkim=pass (1024-bit key, unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=QmHlL4jx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7B76380BB2;
	Sun, 27 Dec 2026 07:11:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lK9c1sa65yqI; Sun, 27 Dec 2026 07:11:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 64AA580B5F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798355479;
	b=k4Y//BPgbMcw23z/4mNEagNsuApOGYhAVdDby2dKrOfJe3Ofj8fEZbDGedVNx7xVHgD5
	 Q4OKx6NCKp+mhMoan7Ho9d+oaaiC5Vk2q7uTTB1gYwBZKXkracBtRWoBXjuHbU7MWqoZ6
	 uHQX9DxZApnqOUAcPjN7zgAOnVAqinAqg/TwuMVGea8LF3C08xAde86SmFNBuHg4lJ5by
	 Gpr37uZVAJULLIxZBJc4b3IIPgSKTRNb5Z7SpVggi0a4IPoVpKuMvDRWrfIUJ5fqEyaC+
	 mc/aG0j51v1VGCKtQHgT0W/WtJH52EpaqPmNnwg/8vvn1qNg32NMX5nS4FaINgcA+9g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798355479;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-ZohoMailClient:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jl3EBF3catFX0HT3ZZQ/QB7Pbl7CDAta0WRpHZZ6QqQ=;
	b=je/jDooxcTCO4XvBDLobfdfCBlHB31fdghgHu3J7H1fAAZOjh0YkZC2jetENTGuRalo8
	 dVznMAFFKpYxyztIAaWUbdUifFTId6JyO6Rfh/hvlESX4qy+IsoC3RoNUG7H/DvmR5h6I
	 m+4QcM5lBkJTdnxqa88V5vqXmSd0FrwWV+PdTwZ8UhhYGSreYfSixE18CM6ugR127JDFg
	 6zDVKBAkiuuz8obiMYEXug8DE8VGyF5KsMEXsmOorRoivSfdjC1mCcyu9VbW6PTqCAUgK
	 7LDCxYHJ3th3mIBCQwvaUwpW3gpA6egVWXNlrYXrTGFiHL4JkMuFi3QxU8gmnJnzbrg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798355479;
	bh=jl3EBF3catFX0HT3ZZQ/QB7Pbl7CDAta0WRpHZZ6QqQ=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=SU2qUx98yii/l6QVLJkmjm9iFeQsxkc7Fn8bKTwisn0fvmMAVw1SNA2B6r0JWgNSv
	 mErY9wvg8lNlHEPNN05p79MonTJRuReSvczKb1i65CRuXdC3bsp7+tH4RLeceM/xBT
	 sAry+XVROwTkrqRtCqKgqXiQ8iBAgBlOzOkhToGQ04j1sTgwqwrW8Yqf5kXabfi8MB
	 gESI5R0p+wthlwZrY4wsX58CZ+ByZFNSfMykcInUi6OEb9SLzLOWpPSm6z04V1IoJM
	 CZTECcCTh7BmSsHHx6TYtYopxMqM6ExIqH5gLc+1onq5Xx/Otov4AwgOzEb1kdmekt
	 sAg7Fbyi4NUKw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 64AA580B5F;
	Sun, 27 Dec 2026 07:11:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id CD0711A6
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 07:11:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BEE5B40578
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 07:11:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lexq5qRPBXmo for <u-boot@lists.u-boot-project.org>;
 Sun, 27 Dec 2026 07:11:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6C9534056C
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=QmHlL4jx
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6C9534056C
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 07:11:14 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=QmHlL4jx3NFrHXnIWCY+ps467GWUhderLFiRhFkDPWQh8WcCvh/g1j8hbOh0C/YkO2vkIW90jwj0TiAzp+bXzBmWbHyONYlaM+h97BervTJgQ7LKZFwR4AitX/QXwFSVg/4YZ3H+FmsUHCjBEgBpBDnyDwHVs7uUHREScxKKiC0=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=jl3EBF3catFX0HT3ZZQ/QB7Pbl7CDAta0WRpHZZ6QqQ=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798355459528155.9456482978385;
 Sat, 26 Dec 2026 23:10:59 -0800 (PST)
From: Junhui Liu <junhui.liu@pigmoral.tech>
Date: Sun, 27 Dec 2026 15:10:46 +0800
Subject: [PATCH] configs: spacemit: k3: Enable reset and poweroff via OpenSBI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-k3-sysreset-v1-1-c797bbe2e925@pigmoral.tech>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQ6CMBAF0KtM/pomMEjFXsW4QDrAaIKmgwZDe
 nejLN/mbTBJKoZAG5K81fQxI1BVEPqpm0dxGhEIXLKvmL27184+lsRkcW3JxyGeYnOoWxSEZ5J
 B1/92vuy21/Um/fIrkPMXiXNwym8AAAA=
X-Change-ID: 20261226-k3-sysreset-8027fd9d5438
To: u-boot@lists.u-boot-project.org
Cc: Yixun Lan <dlan@kernel.org>, Tom Rini <trini@konsulko.com>, 
 E Shattow <e@freeshell.de>, Junhui Liu <junhui.liu@pigmoral.tech>
X-Mailer: b4 0.16.0
X-ZohoMailClient: External
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

OpenSBI already provides the spacemit-p1-reset device for reboot and
shutdown:

  Platform Reboot Device      : spacemit-p1-reset
  Platform Shutdown Device    : spacemit-p1-reset

Enable CONFIG_SYSRESET and CONFIG_CMD_POWEROFF so U-Boot can reset and
power off the board through the SBI system reset extension.

Signed-off-by: Junhui Liu <junhui.liu@pigmoral.tech>
---
This is based on the next branch.
---
 configs/spacemit_k3_defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/configs/spacemit_k3_defconfig b/configs/spacemit_k3_defconfig
index b06c3273151..24c11fc0d7b 100644
--- a/configs/spacemit_k3_defconfig
+++ b/configs/spacemit_k3_defconfig
@@ -53,6 +53,7 @@ CONFIG_SPL_CMD_TLV_EEPROM=y
 CONFIG_CMD_GPIO=y
 CONFIG_CMD_I2C=y
 CONFIG_CMD_MTD=y
+CONFIG_CMD_POWEROFF=y
 CONFIG_CMD_DNS=y
 CONFIG_CMD_WGET=y
 CONFIG_CMD_PMIC=y
@@ -104,5 +105,6 @@ CONFIG_SYS_NS16550=y
 CONFIG_SYS_NS16550_MEM32=y
 CONFIG_SPI=y
 CONFIG_FSL_QSPI=y
+CONFIG_SYSRESET=y
 CONFIG_TIMER_EARLY=y
 CONFIG_SPL_LIB_RATIONAL=y

---
base-commit: 76e22b74997a8346a8b63cb51d92fb73041d01a3
change-id: 20261226-k3-sysreset-8027fd9d5438

Best regards,
--  
Junhui Liu <junhui.liu@pigmoral.tech>

