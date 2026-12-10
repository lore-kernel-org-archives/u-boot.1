Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A397606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 07:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CqlJ59Lq;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=puoYdJJ4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DD85340B9E;
	Thu, 10 Dec 2026 07:28:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Dw3SbRNQ_f6x; Thu, 10 Dec 2026 07:28:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3011140B77
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796887727;
	b=WGRb4g72FoQX2raZzvJbgdjY/Dx9bVLg3IS3R2nqHleIQl5p1Yw1b7KNQPELFlgcn6sY
	 I062JlYEKR3gDci3tK6M7ZT7KFS7Ay6tjIK5KVYxllG5u1VXnMqFRDTZvIc5z/9H75Tws
	 1Y38nXmtv9CIISPS2T9jDBJrWCxQ5PWhXXuMw9v8m/2aOeoD80LPahPZw6dUywvUn6LDh
	 YoXB1ZVEfDcI6iXYt/JGnrGZ99zKRr3M9u8NlA8NHDq6jz+dyoCb3zKU2QRJPl57mOk2t
	 v4VVBmEMxGI7hoNZw167xZaMUguPiwRQDLDSoOPx4rjL74d7uewuL10dvEaipPpuwFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796887727;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Virus-Scanned:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=J73cd3oT+N1bwENJi6CeTaHpW+sXagBPx4yFroDmrAE=;
	b=PfqpqW9FgWJvje7IeYFUA8WVbVVG0/PeqTh3uOMHfk9DAQcIdeBbIblGXRVJaTshY0h0
	 S+5v1k5i6gHcZsJua+uK6trB/h0n4BZ3blbp/LzjBr/hMau2PLZ7q6zjT7Y862SNmUHZx
	 CgWlDratv0mDhNAq6nnQ3OAoUVsOyBqS6dJ8dU73EeSWe2hs9ooHqAusEkQmz9bG7szT2
	 coN9tt45LWBSLgKSvCDQ/4lCeSQfXOGS19sDbGDhfDdOlu3lld16bK6Dy0RcnKemAAXbQ
	 qabwL6ZEkuMNjkL3cF1t/RtCp0BFEj5fwLyJuQhqqcXVUSVDDa2STsHEd6idG8ER9dA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796887727;
	bh=J73cd3oT+N1bwENJi6CeTaHpW+sXagBPx4yFroDmrAE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CqlJ59Lq+gvheQ2liXH6MKc39LSPkLl28902Gm86d0zPvlp3uoCqfRjaaYR7ikjaj
	 YexPlC4lcrF3rtFgAI3KIPapcE1I/Xkn0UTMGr2coRasE3Hp/p1qm475ZLJ4Px/6qo
	 JC8v9006iT+jENBPBI7XV7NimPtbbivpOeGpkLB8rqCXa016jBvlJCpLKYAlpoyh1t
	 R8FuqcjTUPyX3WrWp15J9bD/ouCravIl5cNh4/1FvNrh0blrxY2xXxvKk2VUL6rUoB
	 gArdgALBurOY+MLPfsvCATyd0MiNN4qncaVV4GpbhssoScnxFAcESWcZtfmdxC3o+A
	 GcyWXkYYuKxkw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3011140B77;
	Thu, 10 Dec 2026 07:28:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E4F6F762
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:28:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C744C400FF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:28:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3Q-N4RQqHrAO for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 07:28:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8C74040384
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=188.40.3.216
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=188.40.3.216;
 helo=www537.your-server.de; envelope-from=max.merchel@ew.tq-group.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ew.tq-group.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com
 header.a=rsa-sha256 header.s=default2602 header.b=puoYdJJ4
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8C74040384
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:28:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=ew.tq-group.com; s=default2602; h=Cc:To:In-Reply-To:References:Message-Id:
 Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID;
 bh=J73cd3oT+N1bwENJi6CeTaHpW+sXagBPx4yFroDmrAE=; b=puoYdJJ4sHQ3G6Xy8yCLWUBxCl
 MqJLiUJHftPc30Ha3HTNEc71/aor90UWh9YhNoG9JtHo/8I7ajfpVtESIloyXTFfEyvg67tGdFspC
 nKzEY+v145NYE0Bo6JAiuWqQ7c7BYEWyKnPnJRH9eIlHqIEewZqNPaihQO8LwVzv56ATAW0rMvFO8
 XnyWdc8V1aotr+Fab3jYdI01ChAAvpeBLwRGeo/xbB4IUdVyithyTbIZmFL96zaqn8aUBNewc+lcl
 wf0XgC9boMnL2RN0phaMdH7XuFY7vIwdMFCc1my5p+5J186yDDc6qTUzRFA8fOi6rBuKMs0zyFjWl
 K483Twsg==;
Received: from sslproxy03.your-server.de ([88.198.220.132])
 by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.96.2) (envelope-from <Max.Merchel@ew.tq-group.com>)
 id 1xbYa0-0003fZ-1h; Thu, 10 Dec 2026 08:28:39 +0100
Received: from localhost ([127.0.0.1])
 by sslproxy03.your-server.de with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.96) (envelope-from <Max.Merchel@ew.tq-group.com>)
 id 1xbYZz-000I03-0o; Thu, 10 Dec 2026 08:28:39 +0100
From: Max Merchel <Max.Merchel@ew.tq-group.com>
Date: Thu, 10 Dec 2026 08:28:37 +0100
Subject: [PATCH 2/3] configs: tqma6: Add defconfigs for UUU images
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-tqma6-uuu-v1-2-6b6d2fa2a91d@ew.tq-group.com>
References: <20261210-tqma6-uuu-v1-0-6b6d2fa2a91d@ew.tq-group.com>
In-Reply-To: <20261210-tqma6-uuu-v1-0-6b6d2fa2a91d@ew.tq-group.com>
To: u-boot@lists.u-boot-project.org, u-boot@ew.tq-group.com
Cc: Tom Rini <trini@konsulko.com>, Paul Gerber <Paul.Gerber@tq-group.com>, 
 Markus Niebel <Markus.Niebel@ew.tq-group.com>, 
 Max Merchel <max.merchel@ew.tq-group.com>, 
 Alexander Feilke <alexander.feilke@ew.tq-group.com>, 
 Max Merchel <Max.Merchel@ew.tq-group.com>
X-Mailer: b4 0.14.3
X-Virus-Scanned: Clear (ClamAV 1.4.7/28206/Wed Dec  9 07:24:59 2026)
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

