Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38CCB606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 09:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=atTiZ/lj;
	dkim=pass (2048-bit key, unprotected) header.d=steffen.cc header.i=@steffen.cc header.a=rsa-sha256 header.s=MBO0001 header.b=UwSX9kuw
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D639A60658;
	Tue,  8 Dec 2026 09:10:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jxd9Y9Nj8iIO; Tue,  8 Dec 2026 09:10:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CB2DC60633
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796721030;
	b=jwpFrv3wXk//zk/j+rHkf/GQXsi5sKHjHCsQOt71tMbMQE+LLsUs9KBwbVHhNUsgkmjA
	 6qg6FZfo2kvnTWxFvUMjLSzaCVcHVIcJ+UJtLHBEh2BENmJy+L0pDc+O3FE4w9n4Obx0W
	 TxovsU4Inw2Dn4QzHEWlOdLJShW4zHw7DNm1zkPpzQHCNFh8je+W5OWYW6jhK5EZfnVAd
	 j8Urut0I8KSyZj/fypIF8bIybDs23Ijs0WyGtNmE2m4eg842iR9ZJhLrbHH9lAmqrn9Ma
	 K3x+Yjt0PZRhZt33SX+ty/qjVH3W6PmGNkCHEp0DBT4UPEshx+wjvsbCIbgrV/dM3Sw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796721030;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Rspamd-Queue-Id:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=MOBei6NTl+lVvTYUJpeTo0y1J/5khpIyruK1cBpeasU=;
	b=cALMu7F7s+LVPMHthTsEt064TaJqyoixJp5cjewT66L23eMuqyey1bVJcCo0TzQYTBjk
	 muyQ1VWgIAZbJMLXuNWCeutAh9nnELwJoiC5lIrzBjuOucd1dE+1Rgiv6VfFSIebBk/G6
	 q9ey2Bvc3ckzg14b+1g7oXZSud92fXyWVheSPeJZ/WkVs7X76SpWqQ5+mdFBiwynjDp7b
	 ETUQa2CT1dVjE/pse/MvzGm/vKTievUXrsKk7DvGvc11s8RlHsIEK9ISwhqmbLSPqzCIR
	 zC0fBd5KflMeRDPiSbZ0lG+KT6m/UHTnUq9sRfBQzONKDPxTYvqRMiNsRoxl6k+aQ5Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=steffen.cc;
	dkim=pass header.d=steffen.cc header.i=@steffen.cc header.a=rsa-sha256 header.s=MBO0001 header.b=UwSX9kuw;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796721029;
	bh=MOBei6NTl+lVvTYUJpeTo0y1J/5khpIyruK1cBpeasU=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=atTiZ/ljdW5nwLCVLmdzWnVzddvbe4l5cQxqElLW3TthgbXj5FwKabOIuBfR2UIKi
	 QepbgOGzG1+X+KLPJOwRz1Aepzex0cID5cqwgrg5AZMMY6qQOOL+mx1OjkhIq+U7+9
	 LxpG1VWeVXUXaeTB8/0+PeYjQtAYn4bONR1z7gAA5JQHQa48DmOz0zx4iOJfj3wI0n
	 wECiXvVMicR4M+JW+UAGHL6KWNKcng/x66FCeBetLFpXnzPzwiD6dlT8pVR7QshmT5
	 0TmhT9V24du6z5SO2mSorggVqDqPN49unNIvRf/MDFV73Grb5GbNl2gdv2GBCVvON8
	 584rR4kFJk1tg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CB2DC60633;
	Tue,  8 Dec 2026 09:10:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 070BF158
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:10:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id ECFAE605E7
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:10:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gk9-Mt6JPZuT for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 09:10:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A7C2060633
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=80.241.56.152
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.152;
 helo=mout-p-102.mailbox.org; envelope-from=lists@steffen.cc;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=steffen.cc
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=steffen.cc header.i=@steffen.cc header.a=rsa-sha256
 header.s=MBO0001 header.b=UwSX9kuw
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A7C2060633
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:10:25 +0000 (UTC)
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jkCqJ25R2zKqHm;
 Tue, 08 Dec 2026 10:10:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=steffen.cc; s=MBO0001; 
 t=1796721020;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=MOBei6NTl+lVvTYUJpeTo0y1J/5khpIyruK1cBpeasU=;
 b=UwSX9kuwynaLrB1CEsrtmBfGIdXaCzscus+vWD0zXtGrGsG5D0b7+RzwPcDtnDGUhifCjQ
 PBpL0Soc9YAU0PUS0lQZWz6JQrlDWDgWXV9slivUnHSmusgPjkN4XyBqwUTpEFZywn1cjd
 maJXm4ZAfJ8ppeuCINRmtk2o+ri2ITZ8ghqKrvLZ7FsQY3NoynNQkvfqPmfQkS+gJvUXlm
 GGgJHJZWgiRGIr667xuqDmG2Tr8t9wxxNgso4kN3e5Z9JjdsZyram2Lck5zxr6+oqcRc3y
 KRF4K85+XNsmST0ML8xBYxZgDvKnjZWreThfY+EucYag7C3OCe+z7DwnKQAJ/A==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of lists@steffen.cc designates
 2001:67c:2050:b231:465::102 as permitted sender)
 smtp.mailfrom=lists@steffen.cc
From: Steffen Dirkwinkel <lists@steffen.cc>
Date: Tue, 08 Dec 2026 10:10:04 +0100
Subject: [PATCH v2] mtd: spi-nor: service the watchdog while waiting for
 the flash
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-std-upstream-spi-nor-wdt-v2-1-bc6c57a9e475@beckhoff.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQ6CMBBFr0K6dgxTwEZX3MOwgHYq1UBJp6CGc
 HcB3bp8yf/vzYIpOGJxSWYRaHLsfL+CPCRCt3V/I3BmZSFTeUJEBRwNjAPHQHUHPDjofYCniWA
 zytMiU1I3Rqz3IZB1r119rb7MY3MnHTfftmgdRx/ee3vCbffLyOx/ZkJAOKtaaYu6QJOXDelH6
 609at+JalmWD2f/CwrVAAAA
X-Change-ID: 20261117-std-upstream-spi-nor-wdt-f3e405372cbd
To: Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 u-boot@lists.u-boot-project.org
Cc: Vignesh R <vigneshr@ti.com>, Tom Rini <trini@konsulko.com>, 
 Alexander Koch <akoch@initse.com>, Marek Vasut <marex@nabladev.com>, 
 Steffen Dirkwinkel <s.dirkwinkel@beckhoff.com>, 
 Yuho Choi <oss.patchbox@gmail.com>, David Lechner <dlechner@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, Jagan Teki <jagan@openedev.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796721018; l=2290;
 i=s.dirkwinkel@beckhoff.com; s=20260625; h=from:subject:message-id;
 bh=fWRvd/AprERbDgwSpzCMcrgXBpdaYQ9CxTq4qqtSDgY=;
 b=rdJ3kn5ruHRa8/ztaOhQgHfjl7/Rhog92nOP3ucPzjrsRCLvmEphmiYVpb+f7gK0IwkHEaNPU
 6PSXh/hLS1cBjJpOb1MCJIaUnsHXctMQ7gew462//zNyHcKhP7PtNaU
X-Developer-Key: i=s.dirkwinkel@beckhoff.com; a=ed25519;
 pk=5DcsaSpVtmm7nCi3Bnw5A4vbXI+sg3hBgt8e2A2U/gw=
X-Rspamd-Queue-Id: 4jkCqJ25R2zKqHm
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

From: Steffen Dirkwinkel <s.dirkwinkel@beckhoff.com>

spi_nor_wait_till_ready_with_timeout() polls the status register until
the flash is ready, without calling schedule(). A chip erase is a single
flash operation, which can take longer than the watchdog timeout. The
board then resets in the middle of the erase.

The MediaTek watchdog cannot be set to more than 16 s. Erasing a fully
programmed 8 MiB GD25LQ64C on an MT8370 board with "sf erase 0 0x800000":

  before    board resets after 15.7 s
  after     erase done after 20.9 s

Call schedule() in the loop, as the erase and write loops already do.

Fixes: 7aeedac01534 ("mtd: spi: Port SPI NOR framework from Linux")
Signed-off-by: Steffen Dirkwinkel <s.dirkwinkel@beckhoff.com>
Reviewed-by: David Lechner <dlechner@baylibre.com>
Tested-by: David Lechner <dlechner@baylibre.com>
---
Changes in v2:
- Include <u-boot/schedule.h> for schedule() (David)
- Add the Fixes tag (David)
- Pick up the Reviewed-by and Tested-by of David
- Link to v1: https://patch.msgid.link/20261123-std-upstream-spi-nor-wdt-v1-1-97a7cf1c51d4@beckhoff.com

To: Takahiro Kuwano <takahiro.kuwano@infineon.com>
To: Vignesh R <vigneshr@ti.com>
To: Jagan Teki <jagan@openedev.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>
Cc: Marek Vasut <marex@nabladev.com>
Cc: Yuho Choi <oss.patchbox@gmail.com>
Cc: Alexander Koch <akoch@initse.com>
Cc: Steffen Dirkwinkel <s.dirkwinkel@beckhoff.com>
---
 drivers/mtd/spi/spi-nor-core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/mtd/spi/spi-nor-core.c b/drivers/mtd/spi/spi-nor-core.c
index 7bc889c9629e..b48f4c3130dc 100644
--- a/drivers/mtd/spi/spi-nor-core.c
+++ b/drivers/mtd/spi/spi-nor-core.c
@@ -30,6 +30,7 @@
 #include <mtd/cfi_flash.h>
 #include <spi-mem.h>
 #include <spi.h>
+#include <u-boot/schedule.h>
 
 #include "sf_internal.h"
 
@@ -898,6 +899,7 @@ static int spi_nor_wait_till_ready_with_timeout(struct spi_nor *nor,
 	timebase = get_timer(0);
 
 	while (get_timer(timebase) < timeout) {
+		schedule();
 		ret = spi_nor_ready(nor);
 		if (ret < 0)
 			return ret;

---
base-commit: ddb50d58ee013903c11cb9a8f066cfe0b845b842
change-id: 20261117-std-upstream-spi-nor-wdt-f3e405372cbd

Best regards,
--  
Steffen Dirkwinkel <s.dirkwinkel@beckhoff.com>

