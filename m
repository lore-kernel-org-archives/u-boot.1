Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF84606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 12:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=H80WVk20;
	dkim=pass (2048-bit key, unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=FlpOV7sT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5ECF581EB0;
	Thu, 10 Dec 2026 12:58:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N9AKH7us4_lt; Thu, 10 Dec 2026 12:58:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9331981E66
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796907483;
	b=iHJ5FAuStdbkiWv8kISaDpyABvimndOt79YfvLEa9DgH596znv8cF+JnQaf9tM7nkiM6
	 qu/+JEBm7ufu21segvaI1smZBGvhz4FZ2h9dVBf9NHi2v+obPiXijz6gx5RQCAoEIrlC2
	 mLtRPlkIEca0tRjKPNTq1cuQf/H+pXQlDUCmd8s8RXNw9FNnW8uiGURnOaAQw9ddkodiW
	 0Rs3+nsNgGG6kdZfuprSdP/SNxxVuI5FIoyimPewq4jj2dpAVv5hg0VUgTtT+sHeskFAl
	 6/QSpwfLuwTGCl5PQK60jSEGl3lLgrxKmbOxEEuQ241TDZV9zJoMkXc9p0UBC650JGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796907483;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Virus-Scanned:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=J73cd3oT+N1bwENJi6CeTaHpW+sXagBPx4yFroDmrAE=;
	b=QRXBQx4CQF0JnFuXLdzJoeBEBBK1g0v61K9vIB/U7adzNqVAVHomZ4noSGwYqAwz3zOR
	 fxSswFojfCwbxUByxAQIYPNFoULsE38x6tCHnIO1QhCktY0qAvWwoPlvblhqCVEw8epWs
	 0E0q1VnXCTIpyl5TXMKp8KOIEvQ86zP5KS1IY31XYn+fCLsWPvhoYD+u90kXN1O0iy2f0
	 9icyPf/qgO7gq4kWlHEPpSeC5QjXoBVFMWBd1Ot0xp1HVuT8ko0FX2SHjlIef+rIK0ejF
	 sgH//IYx7wGtjac+VwlOcVDGi+UL5oW2G8UwaP0JK2Co25ff8McU5+sygk1CITK4Lbg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796907483;
	bh=J73cd3oT+N1bwENJi6CeTaHpW+sXagBPx4yFroDmrAE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=H80WVk200WlDuDgjgb2ptlR37BJOuU6Ev5xhsIHeNlCHRA6vGBlx3lxvl/nqmHG6b
	 rbKwh+kkyCdWatqACixbhzg6uaKZNRL+XSuFgWBcece+BLiCZ+/J4KbyI0lQfjNo2W
	 UPCoISHaTlkBirH9SznxFGql5Th5XFsrc+9+r5FxMcShH0R8toA+k+vXRCWGncjLDm
	 v0gf6evQNywQgORz+hwuppF/RDJkGt3r5ybOmJWbcjD7eA7pOf32E+amz9gj9ZB2BD
	 wYGd06K1cTDmBiKji1loJ8ePCVTlPyHjsxLfjx2iE45CV8STzNzE0cHj+rkVaBNhNH
	 j9vgw7Jo/ofvQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9331981E66;
	Thu, 10 Dec 2026 12:58:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7DDCA478
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 12:58:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 60F4D40C02
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 12:58:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PZl-6QWr8AcW for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 12:58:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0F44940AF1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=188.40.3.216
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=188.40.3.216;
 helo=www537.your-server.de; envelope-from=max.merchel@ew.tq-group.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ew.tq-group.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com
 header.a=rsa-sha256 header.s=default2602 header.b=FlpOV7sT
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0F44940AF1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 12:58:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=ew.tq-group.com; s=default2602; h=Cc:To:In-Reply-To:References:Message-Id:
 Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID;
 bh=J73cd3oT+N1bwENJi6CeTaHpW+sXagBPx4yFroDmrAE=; b=FlpOV7sTh5ijFMBMg/vw1ogFg7
 gtZpST6HnQYJZQp/DM5eOAv7IQ0Iebesr1opDRExCFj4KoBfYMy9j2uydv59qP2jOGAtCCRrYeAsk
 Gci2lZ6OqdZRlrWXoZEL4loJlsmLLyGgn2hUcjEG1H9w1g5xnE9VyOioF+bzeb3b7Bk3aQGkBNH4W
 1A0IjnwN2VUNHpAOdvxaPNo10YlZ+ANyy6u6SV1gq+ufS9nOhF7CnWLlmgnKSsCfVUX9VcsDuFkwG
 pNMJUP/gayXnWwhA7/iZvhumCETvW3cwlVlhd4dkt4aizwtd4Lh0LV+95Zc5xh+/WEM3q4/o3Cu6G
 Mu8yp3zg==;
Received: from sslproxy03.your-server.de ([88.198.220.132])
 by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.96.2) (envelope-from <Max.Merchel@ew.tq-group.com>)
 id 1xbdig-000Gvm-1I; Thu, 10 Dec 2026 13:57:57 +0100
Received: from localhost ([127.0.0.1])
 by sslproxy03.your-server.de with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.96) (envelope-from <Max.Merchel@ew.tq-group.com>)
 id 1xbdif-000O7g-0T; Thu, 10 Dec 2026 13:57:57 +0100
From: Max Merchel <Max.Merchel@ew.tq-group.com>
Date: Thu, 10 Dec 2026 13:57:48 +0100
Subject: [PATCH v2 2/3] configs: tqma6: Add defconfigs for UUU images
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-tqma6-uuu-v2-2-611aaa9820cc@ew.tq-group.com>
References: <20261210-tqma6-uuu-v2-0-611aaa9820cc@ew.tq-group.com>
In-Reply-To: <20261210-tqma6-uuu-v2-0-611aaa9820cc@ew.tq-group.com>
To: u-boot@lists.u-boot-project.org, u-boot@ew.tq-group.com
Cc: Tom Rini <trini@konsulko.com>, Paul Gerber <Paul.Gerber@tq-group.com>, 
 Markus Niebel <Markus.Niebel@ew.tq-group.com>, 
 Max Merchel <max.merchel@ew.tq-group.com>, 
 Alexander Feilke <alexander.feilke@ew.tq-group.com>, 
 Max Merchel <Max.Merchel@ew.tq-group.com>
X-Mailer: b4 0.14.3
X-Virus-Scanned: Clear (ClamAV 1.4.7/28207/Thu Dec 10 07:26:00 2026)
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

From: Alexander Feilke <alexander.feilke@ew.tq-group.com>

Add defconfigs for building images with UUU support.

Signed-off-by: Alexander Feilke <alexander.feilke@ew.tq-group.com>
Signed-off-by: Max Merchel <Max.Merchel@ew.tq-group.com>
---
 configs/tqma6_mba6_uuu.config      | 21 +++++++++++++++++++++
 configs/tqma6dl_mba6_uuu_defconfig |  2 ++
 configs/tqma6q_mba6_uuu_defconfig  |  2 ++
 configs/tqma6s_mba6_uuu_defconfig  |  2 ++
 4 files changed, 27 insertions(+)

diff --git a/configs/tqma6_mba6_uuu.config b/configs/tqma6_mba6_uuu.config
new file mode 100644
index 00000000000..27012769ed7
--- /dev/null
+++ b/configs/tqma6_mba6_uuu.config
@@ -0,0 +1,21 @@
+CONFIG_BOOTDELAY=1
+CONFIG_BOOTCOMMAND="run fastbootcmd"
+# CONFIG_ENV_IS_IN_MMC is not set
+# CONFIG_ENV_IS_IN_SPI_FLASH is not set
+CONFIG_CMD_USB_MASS_STORAGE=y
+CONFIG_USB_FUNCTION_FASTBOOT=y
+CONFIG_FASTBOOT_BUF_ADDR=0x12000000
+CONFIG_FASTBOOT_BUF_SIZE=0x10000000
+CONFIG_FASTBOOT_FLASH=y
+CONFIG_FASTBOOT_UUU_SUPPORT=y
+CONFIG_FASTBOOT_FLASH_MMC_DEV=0
+CONFIG_SPL_USB_HOST=y
+CONFIG_USB_GADGET=y
+CONFIG_SPL_USB_GADGET=y
+CONFIG_USB_GADGET_MANUFACTURER="FSL"
+CONFIG_USB_GADGET_VENDOR_NUM=0x0525
+CONFIG_USB_GADGET_PRODUCT_NUM=0xa4a5
+CONFIG_CI_UDC=y
+CONFIG_SDP_LOADADDR=0x177fffc0
+CONFIG_SPL_USB_SDP_SUPPORT=y
+CONFIG_SPL_SYS_MALLOC_SIMPLE=y
diff --git a/configs/tqma6dl_mba6_uuu_defconfig b/configs/tqma6dl_mba6_uuu_defconfig
new file mode 100644
index 00000000000..bef7d534bae
--- /dev/null
+++ b/configs/tqma6dl_mba6_uuu_defconfig
@@ -0,0 +1,2 @@
+#include <configs/tqma6dl_mba6_defconfig>
+#include <configs/tqma6_mba6_uuu.config>
diff --git a/configs/tqma6q_mba6_uuu_defconfig b/configs/tqma6q_mba6_uuu_defconfig
new file mode 100644
index 00000000000..b6ac7bd62f8
--- /dev/null
+++ b/configs/tqma6q_mba6_uuu_defconfig
@@ -0,0 +1,2 @@
+#include <configs/tqma6q_mba6_defconfig>
+#include <configs/tqma6_mba6_uuu.config>
diff --git a/configs/tqma6s_mba6_uuu_defconfig b/configs/tqma6s_mba6_uuu_defconfig
new file mode 100644
index 00000000000..7877440ef04
--- /dev/null
+++ b/configs/tqma6s_mba6_uuu_defconfig
@@ -0,0 +1,2 @@
+#include <configs/tqma6s_mba6_defconfig>
+#include <configs/tqma6_mba6_uuu.config>

-- 
2.53.0

