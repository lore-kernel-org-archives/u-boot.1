Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25970606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 18:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SKYNEksu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DJ4/8BOg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F25D9407A0;
	Mon,  7 Dec 2026 18:14:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5yyjD94JnKyF; Mon,  7 Dec 2026 18:14:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 944B0408A5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796667288;
	b=Rg+C4Wjg6zh5XYbJ+pirkxeQiLGOwAQ/l2cqg4J7lpT1TsuHuP3L4gkKmyisH6PvdYFd
	 JNOIdpaQApMwo77Zt5zABKtGXtzI2HATjHmM7N/Y/ML4JGVWOcVgyWqWuAdvWxvW9z13e
	 tht55teH0aGWe9+GklmpttWUGMXpQZY6pRP14pyOJ7GgYYBs9knfexs5AM6We0VT7ta5M
	 LPWLUISsnTCpapGy/B4kqKIpzOf0pB07Zfy8PywdjSciWu7mKBHQtT7vc7xjurrBedlz4
	 JTqGUUmhO+6V6RT+yE0ao1PCfGLEX7kkuCthLqFsaV2w6blnTZDwqUBA3ePFgp3C2aw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796667288;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=jX0rlwqeJUYbVPqdaMcQCUiLiSxRey5agd7mg30YFUM=;
	b=GdwAXAnh5OHhK+6of2kfJtPAbx7MdefG+oh18lhFj1oU+/wEnna/3zfpdDmPBzhhXx4q
	 kdX87oS26rNS0NzHwlfiGIwEO1gCuu44387V1u+qjiHx4gqb6WrZlxmeH/cgcbLjksqXW
	 vGO3HN0Xaj/+bdhb96aPV08R8cq2fKs/3IbDnHEO2+bkRAJHABsmY80VlcG0ZWco1cLuf
	 f2a0VElQT+EQ9CV6djwjZJ34E8iJKiWf64jpips8f8URZwCuDOTVRnfi9gIssosj7Qd/j
	 GfGS4pQ+sokqaCXxMbWW+H2NddrwapOO/QZd0NcwNBWWYIdg+JB25ZAISZ+cWi9hP3Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DJ4/8BOg";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796667288;
	bh=jX0rlwqeJUYbVPqdaMcQCUiLiSxRey5agd7mg30YFUM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SKYNEksuQZJEMpwaGEnfbD20hOjaBNYzTCE6yy7g9z2z/Q5VY6NDiInParxflW0nW
	 oZm7p6SuTMmPlMxDvNqXgKHfq59aXDvBU0aeWD1XgivddY29doMBevHJhiv8deq0HA
	 1yB4h6UClXd3bEQIavhYOypiQPUxMXU98YdVgwvMqQz3OMsqWJ9nXGVA327hbbxPOp
	 fxBzwqH8wSKfM9fVu+S9vw7j7IvVr3MQXbKrk/ghGuQrkqIeSZn6+GFO2vgLkztMn+
	 WnYS9iJJSLnYi0mFWO1l3uZsWlvl5luGc8GmlZnQB6aJWu52eXdOVTQaSeurKSsGnZ
	 Z8GK8uiQhX61A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 944B0408A5;
	Mon,  7 Dec 2026 18:14:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id EF1E8E0
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:14:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EA9A6406DD
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:14:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Bp2vJlm9m2on for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 18:14:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1EA7E40735
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32f; helo=mail-ot1-x32f.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=DJ4/8BOg
Received: from mail-ot1-x32f.google.com (mail-ot1-x32f.google.com
 [IPv6:2607:f8b0:4864:20::32f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1EA7E40735
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:14:42 +0000 (UTC)
Received: by mail-ot1-x32f.google.com with SMTP id
 46e09a7af769-845788309b4so1586953a34.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 10:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796667281; x=1797272081;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jX0rlwqeJUYbVPqdaMcQCUiLiSxRey5agd7mg30YFUM=;
 b=DJ4/8BOgwsbCjyD8OS2Pp4+6TcmuZW76GUdZjBZgMWbh6QC7YDlH9tqwjRj8naRnAr
 pqn+IL8gyewnBGlwjfB5FY+oRNOBkyFa0QFBw2n3Xd8wqUSYyWBJXGn4heiHuB8DeVmM
 t6CFa/DvVPLcSPtnvtw5qYAfNp9j/Kdt7bvKVKFnldrEFNgDO3N1gO9LCWGgkr+gO1Nk
 MwWnvVK2TRbeuhhUh7ZDw739D20fRU5Nh6XiF7Lv4W6ZMNgOGybRcG1ETHm1b7FblbQv
 DZaCRYJzgZUUi3g74n70f2saj6QJa4UBGUpBRhmbmgo+JFUj8oNNooGGhzlq+dtNdRXD
 YJOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796667281; x=1797272081;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jX0rlwqeJUYbVPqdaMcQCUiLiSxRey5agd7mg30YFUM=;
 b=B1J4VZhBWrvebxF2nS+H6HJyFQqoi4rFQRGQoMCocQrK3z7NaoDlgaRvY5XYpmZYe1
 Yb/0jJ/cA/ay3IgQjID4aGGFrd0BzMbcfL2fK3cGFDHoYDJmC/gyB8gNvjQGjWMiPPCY
 ZSuet7fnEgMTAomZDHy2kv1hGzLAsewY33JqvgTGUFP/+pYtZ4t8eAoNfi4Jl9i/b3n3
 wmor5AQKmMqs8fCWbxN/bQmyxeLV80bYQAlWmaZnHC03AgAlQsvgmqAzOLYpmoLkmR/z
 tSSwJyx8nBkrj4Z2YWPdhKAZjsPJ0MQfx/f9zjYDJnEL2rpNDSjoyoHTqHIKS5vC64iU
 niZw==
X-Gm-Message-State: APuU4Z/ph6zMl4NAI/XsLylIda1o6GNukVIQ1/dFuGEcJj9yPYq+nomG
 vR5UVWsBkcnScR4L+LHOvB7Rxlu+osU3BWZKDGnpsfiyoAC2wiQCmAfe
X-Gm-Gg: AZFdTZdW6nqzjh9fBYvnM2X0Zm3ezqiQJ8nVLCRw45/vJkfAxhJlcl8o455QqsI1msA
 2ZjAk9lf6D+04ce4M9/MnLjJ/7tHqUJS/1OL+gDn50R9nSN4+b1OqgrMZPbaAbgM/kN5+osp47+
 9OXQe1iwdSKMOaCx/FQpAglT39tKdZ0XhS2RHtemWHfn/ax+ile9uICWehsjOG8+6i6z3LlqcBq
 wEMqTAOPaE6s2zwMWehicDMsuzpwdhgSEiKLjSmjULPDL1r/wPMwv4SDYf3B2sJAqc/jvt3xYHu
 a7PpVFuX01LDsX6GIb8nqlPbGdXpAJnp/4c74Yh4QjOSQfUvZpenfekC0vzc0BG/hTWOqeXESOc
 S8la5gfUKCCM15VFPRiZLSDL272z/qRHBMCvQiC1lmP7T3YIz50s3zWOFSfNAZLUa27lWv2Pty6
 mMH9Taw3wXEu5SWGMp8HXMn9ZVBL8FAOtX6HtqMY5d5NOvkwRM/IJ8AuNQfIHrp/gq98j7BJl9g
 HyuEWjvP4f3o4xHa0qSAFzzYT7VyJdhEFPqAsXT0kyCawJA4mD+/mQ5c9pqR9tAxfpumfko7BFn
 2YXttYkcCI+FvA4X2BL5z/Q1UnTw8SLrukZFd64is/DolGESwRFLn0snP4XgA6CDB839sD/t1/r
 eYlYazPDmbIZDnDkbXR5PG7Rp/KVHSP7sk6Y6Qz3PJPCLV6n6yzVM3KtphkTShuhI7MxWA9efLY
 xH732GikFpOKovAb5b3GTImX/YLkuNtdbFCeUz2VcIkXaD0Spwb/+qM/I=
X-Received: by 2002:a05:6830:4ac9:b0:829:2af1:a07d with SMTP id
 46e09a7af769-863f898bf7dmr11803237a34.5.1796667281587; 
 Mon, 07 Dec 2026 10:14:41 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f815f267sm11798774a34.2.2026.12.07.10.14.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 10:14:41 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 11:14:09 -0700
Subject: [PATCH v4 03/11] net: fastboot: preserve UDP reply cache across Query
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-submit-lwip-fastboot-v1-v4-3-32df5fe57584@gmail.com>
References: <20261207-submit-lwip-fastboot-v1-v4-0-32df5fe57584@gmail.com>
In-Reply-To: <20261207-submit-lwip-fastboot-v1-v4-0-32df5fe57584@gmail.com>
To: Jerome Forissier <jerome.forissier@arm.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: u-boot@lists.u-boot-project.org, 
 Guillaume La Roque <glaroque@baylibre.com>, Tom Rini <trini@konsulko.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Kuan-Wei Chiu <visitorckw@gmail.com>, 
 Simon Glass <sjg@chromium.org>, Vitor Sato Eschholz <vsatoes@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Mingtian Li <limingtian@email.szu.edu.cn>, 
 Mateusz Furdyna <mateusz.furdyna@nokia.com>, 
 Casey Connolly <casey.connolly@linaro.org>, Sam Day <me@samcday.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Alessandro Rubini <rubini@gnudd.com>, 
 Julien Masson <jmasson@baylibre.com>, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A Query can resynchronize the host with the next expected sequence
number. If its reply replaces the saved Fastboot response, retransmitting
the preceding request receives the Query packet instead of the cached
response.

Build the Query reply separately and keep the last sequenced response
available for retransmission.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 net/fastboot-udp-common.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/net/fastboot-udp-common.c b/net/fastboot-udp-common.c
index ce26ece494c..a45551700de 100644
--- a/net/fastboot-udp-common.c
+++ b/net/fastboot-udp-common.c
@@ -30,6 +30,8 @@ static unsigned short sequence_number = 1;
 static const unsigned short packet_size = PACKET_SIZE;
 static const unsigned short udp_version = 1;
 
+static uchar tx_packet[PACKET_SIZE];
+
 /* Keep track of last packet for resubmission */
 static uchar last_packet[PACKET_SIZE];
 static unsigned int last_packet_len;
@@ -51,7 +53,7 @@ static void fastboot_udp_send_response(const char *response)
 		.seq = htons(sequence_number)
 	};
 	++sequence_number;
-	packet = last_packet;
+	packet = tx_packet;
 	packet_base = packet;
 
 	/* Write headers */
@@ -64,6 +66,7 @@ static void fastboot_udp_send_response(const char *response)
 	len = packet - packet_base;
 
 	last_packet_len = len;
+	memcpy(last_packet, packet_base, len);
 	fastboot_udp_output(packet_base, len);
 }
 
@@ -118,7 +121,7 @@ static void fastboot_send(struct fastboot_header header, char *fastboot_data,
 	 * We will always be sending some sort of packet, so
 	 * cobble together the packet headers now.
 	 */
-	packet = last_packet;
+	packet = tx_packet;
 	packet_base = packet;
 
 	/* Resend last packet */
@@ -204,7 +207,10 @@ static void fastboot_send(struct fastboot_header header, char *fastboot_data,
 
 	len = packet - packet_base;
 
-	last_packet_len = len;
+	if (header.id != FASTBOOT_QUERY) {
+		last_packet_len = len;
+		memcpy(last_packet, packet_base, len);
+	}
 	fastboot_udp_output(packet_base, len);
 
 	fastboot_handle_boot(cmd, strncmp("OKAY", response, 4) == 0);

-- 
2.53.0

