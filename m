Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF188606A322
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BHxdQ8lR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=TqNnrAEd
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BD0A38213E;
	Wed, 16 Dec 2026 12:52:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F-cPWJlIfM7l; Wed, 16 Dec 2026 12:52:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6577D821B4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797425537;
	b=eR+sdPwL4qdHaVxNlIDkV+qn/moFHm4ziX6IFb5NoiicamcPIytWofg7qsfFLuuK0vv1
	 7m5H8mm3a0jXDFDd0K7NrM2iI/JnZxYlHJ4KnoKDusSLFffPL9z0oD3hjJ5695npiAU+S
	 kAF6SxCocOrYdCC3XPzrmqvM/cuSV3NV96dA9UoqSpxSD41lnxtKQ0TmQ7VE4Ss0JhxOT
	 MON1TF5imq4+gS5M4Wec2wxWndJVUGz89aKpQji8Q54uaur+cAifRaI7R3HVF4Gw7TSnB
	 joQjTa2fEp7i+VI261egtEwWgK1JIfLxYBKReDm+iYbLsVAJzbNEexRTtE19M3m0gXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797425537;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-ZohoMailClient:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=OoV30XSS06VYmQp5BRBI7Yk4y4q3bo+ggeMWZvyOIQs=;
	b=Kg3N97GX4rnHWjfTnfCgGQEfeiXRCitVA0D9CRtaOVUSnxS3xAjeZUQwrcPpDxzAKz8H
	 SKbz26vsH0LE0wxmi7E+F0nlZYaF/KSux+JS0ihCEbUL58SBOqNkG1wND+8KRG5jqABFu
	 FJGlY4e6nPZXb20GQo45POqcsuo2K2/zUFydf0gNJhHncv8N+rclhqP4HOAR/L+l5NB34
	 jdrQrTxqmTkVz9pX8RBqn6Ohruqo6Fb33aYz0Q0UWps0goGrZmx4FKD2MOCSjP/i+FeBZ
	 cZrGNUbi/hEmbuiOxTMrS3ud/bqevT/qvpcs9eC/LfwnDe/JldwXuF9I8i+7SK8jjuA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=none header.from=pigmoral.tech;
	dkim=pass header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=TqNnrAEd;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797425537;
	bh=OoV30XSS06VYmQp5BRBI7Yk4y4q3bo+ggeMWZvyOIQs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BHxdQ8lRLswuv4OyymSWH0ZbKzUpGiCgxWciPRQtuS/Dhqb3WwVMx6pL7yjA/ydgB
	 mHWEBcA+BOZWgfiAW113qqi91Dd2soWt8GeE0Fc6R6fB5mQKJsZsCaJhVADoLHSc2T
	 0yFC9BIb+jCZhYu+YdMnKXfsaUR9+W1w/UvEJEnjgXQGRkY+sj9AX8rhopHzLgut5T
	 tediP57uMs2oJHjorqmtGhvqoETwn85hbJ61iG1AngHBfHgFJ6PZ3KalliW1mpt5T/
	 mWeu3yXUZbWZYnpeIFJ1XPrp4SiJMvkuRvybng8ebfnzhy0U5L+ZXViSS7PFeZ8f/F
	 ZdL1DGrwMhE2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6577D821B4;
	Wed, 16 Dec 2026 12:52:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 66A66111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:52:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4C13C821B4
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:52:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LyYKGJcZ9ztR for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:52:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 65B668213E
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.182.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.15;
 helo=sender5-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=TqNnrAEd
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com
 [165.173.182.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 65B668213E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:52:14 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=TqNnrAEddl/F5WZoxVfOCEc1iryaH9P2KxrB8gvbn3uG0Yq+Azr7N5elLm2q3M2fH5WGVyvsB9IvojpLv2E186Ldwwz9NMfrGXeTl0ucHyF6/EUkpWtmg6W/af4iqr8JCtEv+rtrFC7aBq+FV3ZGgOWhY95mS/iSLYPJNoZaNO8=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=OoV30XSS06VYmQp5BRBI7Yk4y4q3bo+ggeMWZvyOIQs=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797425521595320.61083598957055; 
 Wed, 16 Dec 2026 04:52:01 -0800 (PST)
From: Junhui Liu <junhui.liu@pigmoral.tech>
Date: Wed, 16 Dec 2026 20:51:28 +0800
Subject: [PATCH 1/2] fastboot: spi_flash: Check raw image size against
 partition size
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fb-spi-flash-partition-v1-1-60f76709654c@pigmoral.tech>
References: <20261216-fb-spi-flash-partition-v1-0-60f76709654c@pigmoral.tech>
In-Reply-To: <20261216-fb-spi-flash-partition-v1-0-60f76709654c@pigmoral.tech>
To: Guillaume La Roque <glaroque@baylibre.com>, 
 Ariel D'Alessandro <ariel.dalessandro@collabora.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, David Lechner <dlechner@baylibre.com>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, Yixun Lan <dlan@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1537;
 i=junhui.liu@pigmoral.tech; h=from:subject:message-id;
 bh=e0sSCOZhTGrknq1hBLKpPag3WAiYFxL/SocuEP2HNME=;
 b=owGbwMvMwCWWvDb1VEXc8j+Mp9WSGLKVOhPWmbN/DXmZ0iY5I+vErts331qfaX6gkd5brVe7V
 Fvc+sWmjlIWBjEuBlkxRRYuf/F/1jo8344ItN6HmcPKBDKEgYtTACbyZSUjQ2Ps0d+tM7YnWBTr
 /jQQ0OgXmqsasD3/pM8ixekB6hdSlzP8U1RN3/jBNrXLMbFBsspp5okbE7Yo7T/uI3S3svjRvvm
 VvAA=
X-Developer-Key: i=junhui.liu@pigmoral.tech; a=openpgp;
 fpr=15B30CC69C4BF0CC3C08F85A2A90CDC122DF37BF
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fastboot_spi_flash_write() erases and writes raw images without checking
whether the erase-aligned size fits within part_info.size. Flashing an
image larger than the target partition can erase and overwrite adjacent
partitions on the SPI flash.

Reject raw images whose erase-aligned size exceeds part_info.size.

Fixes: afca60620ad7 ("drivers: fastboot: Add support for SPI flash memory")
Signed-off-by: Junhui Liu <junhui.liu@pigmoral.tech>
---
 drivers/fastboot/fb_spi_flash.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/fastboot/fb_spi_flash.c b/drivers/fastboot/fb_spi_flash.c
index 1d292f81146..13425c42c3b 100644
--- a/drivers/fastboot/fb_spi_flash.c
+++ b/drivers/fastboot/fb_spi_flash.c
@@ -198,11 +198,18 @@ void fastboot_spi_flash_write(const char *cmd, void *download_buffer,
 		ret = write_sparse_image(&sparse, cmd, download_buffer,
 					 response);
 	} else {
+		u32 erase_size = ROUND(download_bytes, flash->erase_size);
+
+		if (erase_size > part_info.size) {
+			pr_err("too large for partition: '%s'\n", cmd);
+			fastboot_fail("too large for partition", response);
+			return;
+		}
+
 		printf("Flashing raw image at offset " LBAFU "\n",
 		       part_info.start);
 
-		ret = spi_flash_erase(flash, part_info.start,
-				      ROUND(download_bytes, flash->erase_size));
+		ret = spi_flash_erase(flash, part_info.start, erase_size);
 		if (ret < 0) {
 			printf("Failed to erase raw image (%d)\n", ret);
 			goto fail;

-- 
2.56.1

