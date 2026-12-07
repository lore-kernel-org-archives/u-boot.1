Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508D5606A330
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 18:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Rt5VJfdl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GKPiyHuh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 295DC810E3;
	Mon,  7 Dec 2026 18:15:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y5_mCZ8nu9f9; Mon,  7 Dec 2026 18:15:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F3D7F81112
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796667305;
	b=bsB3RZanXU86dHNylMSaJA5dqD4QM+fZgxgeYp0D352mGg+g3qLYBqJlW5TKmcXD8ysD
	 mPyQTOo7O6mv2cU7ybGV2ikk098b0H6CE8/91Jwo46iU/RUBi7sRrSGcD7JgQQ1Rlhpjm
	 YkhhKNYATmeNZd+KnNEps8gZSnzvM1WAd6hgipWzrbcQZFvZRA0RIWJDWjhca35Xb/QV4
	 AzXpYk7QMeicPVLp/sczhRADyHW5EKg3fqZuXZOMFyR5VHPy0GHJNaNhFB/4v4yPPeZyj
	 5B/U6BXB0xKVHoO47OgTDvUHqe+j9sh8+Eb57hbncPg0OLnMQpXNjX4+A0+flIndsXw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796667305;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=94kqOElLab2K65MB7OqOWfkBu2p7ITFhK8w/aFiq9Sc=;
	b=bvMSEZNB60fNkmfwb4dWoHcCMlwFie/WXtIgCwdeIHo6NuxjDYHc2Wn0bASwGMqIngvI
	 49WQz7CL8lGlib39SC4OeElXKWayCpLhKEdkQv7qRDlOYvNeLb5xdz1zkJLbmf9eICgBc
	 crFhhOm02aAn07meD6U7FJw50FZtn8sZinuEodN8ZdDFAJl62TnlJOKc6GcOE693fbAup
	 HoZbL1riWVrbECkix3/db9qYeTNZSHINzIrsKAPzoR197dJTthFciynySW8Sf1fWQ0Bif
	 0r/0/TJ7VNfSnJntEUhXmsA0fXzpLt9qbPpYcM/YwbMLg7ffPhYiDIId7Nd2YSxgRHA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796667305;
	bh=94kqOElLab2K65MB7OqOWfkBu2p7ITFhK8w/aFiq9Sc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Rt5VJfdlsAMcCXK9xgPKQSXvuz3RGkPHUkw35iM36sRCxeV8UplbWKP5ikwnzXaBg
	 6f8ly/hqHvQ062ziKAvQHdxhGw3pzYr1raU9R+xaKFO09C7BC2V0jN8rBg3yNZnCHo
	 1nv8HXs4xJ+22qPSUMoK+8r/tHKslCtX9BdnHv+trlKDhs0BI/3DGiyl8mLWSmzfOg
	 Q+dQLmQu6WRzIVGnD6NFkJjCN6FUpgHf33fFeMunm2+jafjbQBj+F6iiyW8T3aSZGD
	 jH7RLuiLxgGDyf3NklVc7JAZHO8i8OUADcxoxY7cb92VQSzGGhoAcRpFBaZpCEn37i
	 nk3UDilM//zPQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F3D7F81112;
	Mon,  7 Dec 2026 18:15:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id EB274B6C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:14:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D116240741
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:14:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b94RVJAlyLVo for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 18:14:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AD87540938
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::332; helo=mail-ot1-x332.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=GKPiyHuh
Received: from mail-ot1-x332.google.com (mail-ot1-x332.google.com
 [IPv6:2607:f8b0:4864:20::332])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AD87540938
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:14:51 +0000 (UTC)
Received: by mail-ot1-x332.google.com with SMTP id
 46e09a7af769-862a5b64755so1946875a34.2
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 10:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796667291; x=1797272091;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=94kqOElLab2K65MB7OqOWfkBu2p7ITFhK8w/aFiq9Sc=;
 b=GKPiyHuh3hTUtZCYPh+UItzSiNX2AjvqI+smxGG6d35b3ZQnqRgy1fEQBIgjuZ5GD5
 ZW1wDoDZKIuZahx4Qd85SCPg4Q7BI2b4qMela5a0rNOrOhO35g3M1tFG+ZPPumRn74f9
 l+PUBOYud7P0jDE3jQYyLNfBFnALzy19ljd+ETVLVu8rG0D9GTR3+g78NdePZ8zoCQMF
 1DXR32WXV5FYp6Gh0JyaYYSHD1rfGceLTjBqjYWDaNZy4h7FONVvCsxk82P6g0RUCakN
 1xpb/whmaMAVTsDNQfK2U398AkCrk+8lbUY8cANVRgLKA2NeRUfj4PNuxzbsRgtYtbAJ
 BCWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796667291; x=1797272091;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=94kqOElLab2K65MB7OqOWfkBu2p7ITFhK8w/aFiq9Sc=;
 b=dQToMjRO225dH6lMUSbYKNt9KWYKtSsmWHpDz/S6lGJ1CKgqijPGe4p880JrorMvti
 VAu2W6dyrMptvIsetOrmHjQfITTRSak6eG9ZwhBDUCXkOPCx0de2AMsZ7f9/ZfE8pwcO
 X0UbrzovrY71G6QjJJXjtwfeiCsYvbaTAWIgFQl0MK6PrOMpapXGesl9Am0pKeAjubMa
 kpVkaCkI5fFTUhm9DK+MlhHZLUZrIPUFyHql20WxNNi/dk98qWQxecmyCqLP+EuMDKxP
 lx3K22jt/jDfnlRcRhWym/zWCJ2/xWzX5d/Lz9WDYvJQUnKiAFxU9TiQu/jL7/0Ua6jw
 ritA==
X-Gm-Message-State: APuU4Z8u/SXopG3NtgTl81qvmpyFjldgcUpt5WHSKQIRIbvrgW/pur5A
 pOIoC/GjdGxO7avXMrsGncUupDz3P6hc+eACr+gznZHDcwC6yD6P5f7R
X-Gm-Gg: AZFdTZfZO5w3IUCzMgOVb3L12lRmJyvNzLi3nDQojDgl+Pxz/A2fZl7stJfeHCB4WMr
 EGXc/dsZYISd+Mv984fCylWUXMCmHsXHkurcbF/jm722jwdK2sC9AwHSuGLUPF8LbDxm4Ldq3+0
 oymmmbb6Ckb2eMXy32XZz4bYy/1I5/+XYff9ddR4uddsDpcqy7OduyvMb9+2r2l5ztjw7crgPlS
 GmQU16xUEHTbVNc55sZdZDvi8u30ycYWw7qBprQHZOK0+obxPEGWNVVasNuvpPG8fSAZce9ZeZx
 LtVcA+kXJgdqL0Tnblq60khKkJsldcHziEpiSSvDfsaPZqiHGPI4KHEnUqct2nYTDBUcwA6Afgi
 yMMqkIG0sRv91XIa3WN9OlDiFkVlc1CLZWxlja2v+G+OpvIw+9vXmpHr0+gbZyLlMlLSWA3wg5m
 2BO0421ymcokVJs7kQYVFvsNkjuCHeFs2JVegVb9AE2utGxdE0VN87hFrpJlAnzjRjlv2e3dhva
 rTuIGy7/FtB+963ddDyDuHqWD09HDXUylBwRS5u2yfdE9q1qBvj73TMlTNvKE6gBe/Xopmf8u1K
 Hk1D2Rw/Juj43rgsCeI3/Wiv9UsI1eW6g0E6sXWgyfFBqZX1ODzckah8t4VJ3XYoQGLUofr8jU3
 P366p0OZsWeGVrsdCp8ykHORvViSapVikQ0AlTvxSUaVZWpaRg5N5rGF06JOnkoqivez1gqDLkj
 7jSmzRCBJ8GkqJDuU3YdKbOx/ZZ1gzd9lH9v7r4I7ZsGjh8zw7NhyFGgFR946gPChfMUuP86qCN
 SwK
X-Received: by 2002:a05:6830:411a:b0:863:f069:4b91 with SMTP id
 46e09a7af769-863f89fb311mr11441811a34.11.1796667290851; 
 Mon, 07 Dec 2026 10:14:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f815f267sm11798774a34.2.2026.12.07.10.14.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 10:14:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 11:14:16 -0700
Subject: [PATCH v4 10/11] net: lwip: add TCP Fastboot server
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-submit-lwip-fastboot-v1-v4-10-32df5fe57584@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the lwIP TCP transport for Fastboot commands and downloads, and
select it from the fastboot command when enabled.

A TCP frame can contain a command larger than the local buffer but
within the protocol limit. Consume the complete frame and reply FAIL so
the stream remains usable for the next command. Reject lengths above
the protocol limit as malformed.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 MAINTAINERS                |   1 +
 cmd/fastboot.c             |  12 +-
 drivers/fastboot/Kconfig   |   4 +-
 include/net/fastboot_tcp.h |  12 +-
 net/fastboot_tcp.c         |   2 -
 net/lwip/Makefile          |   1 +
 net/lwip/fastboot_tcp.c    | 313 +++++++++++++++++++++++++++++++++++++++++++++
 7 files changed, 334 insertions(+), 11 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 7ee38bb9a30..d5f4bd706a1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1047,6 +1047,7 @@ F:	net/fastboot-udp-common.c
 F:	net/fastboot_tcp.c
 F:	net/fastboot_udp.c
 F:	net/lwip/fastboot-lwip.h
+F:	net/lwip/fastboot_tcp.c
 F:	net/lwip/fastboot_udp.c
 F:	test/dm/fastboot.c
 F:	test/dm/fastboot_udp.c
diff --git a/cmd/fastboot.c b/cmd/fastboot.c
index baa73d9ee4c..75f9f66f4ee 100644
--- a/cmd/fastboot.c
+++ b/cmd/fastboot.c
@@ -10,6 +10,7 @@
 #include <env.h>
 #include <fastboot.h>
 #include <net.h>
+#include <net/fastboot_tcp.h>
 #include <net/fastboot_udp.h>
 #include <vsprintf.h>
 #include <linux/printk.h>
@@ -37,7 +38,6 @@ static int do_fastboot_udp(int argc, char *const argv[],
 	return CMD_RET_SUCCESS;
 }
 
-#if CONFIG_IS_ENABLED(NET_LEGACY)
 static int do_fastboot_tcp(int argc, char *const argv[],
 			   uintptr_t buf_addr, size_t buf_size)
 {
@@ -49,7 +49,8 @@ static int do_fastboot_tcp(int argc, char *const argv[],
 	}
 
 	fastboot_init((void *)buf_addr, buf_size);
-	err = net_loop(FASTBOOT_TCP);
+	err = CONFIG_IS_ENABLED(NET_LEGACY, (net_loop(FASTBOOT_TCP)),
+			       (fastboot_tcp_run()));
 
 	if (err < 0) {
 		printf("fastboot tcp error: %d\n", err);
@@ -58,7 +59,6 @@ static int do_fastboot_tcp(int argc, char *const argv[],
 
 	return CMD_RET_SUCCESS;
 }
-#endif
 
 static int do_fastboot_usb(int argc, char *const argv[],
 			   uintptr_t buf_addr, size_t buf_size)
@@ -132,10 +132,8 @@ NXTARG:
 
 	if (!strcmp(argv[1], "udp"))
 		return do_fastboot_udp(argc, argv, buf_addr, buf_size);
-#if CONFIG_IS_ENABLED(NET_LEGACY)
 	if (!strcmp(argv[1], "tcp"))
 		return do_fastboot_tcp(argc, argv, buf_addr, buf_size);
-#endif
 	if (!strcmp(argv[1], "usb")) {
 		argv++;
 		argc--;
@@ -146,8 +144,8 @@ NXTARG:
 
 U_BOOT_CMD(
 	fastboot, CONFIG_SYS_MAXARGS, 1, do_fastboot,
-	"run as a fastboot usb or udp device",
-	"[-l addr] [-s size] usb <controller> | udp\n"
+	"run as a fastboot USB, UDP or TCP device",
+	"[-l addr] [-s size] usb <controller> | udp | tcp\n"
 	"\taddr - address of buffer used during data transfers ("
 	__stringify(CONFIG_FASTBOOT_BUF_ADDR) ")\n"
 	"\tsize - size of buffer used during data transfers ("
diff --git a/drivers/fastboot/Kconfig b/drivers/fastboot/Kconfig
index 4a9d37afc78..c4c6406d586 100644
--- a/drivers/fastboot/Kconfig
+++ b/drivers/fastboot/Kconfig
@@ -43,7 +43,9 @@ config UDP_FUNCTION_FASTBOOT_PORT
 	  The fastboot protocol requires a UDP port number.
 
 config TCP_FUNCTION_FASTBOOT
-	depends on NET_LEGACY
+	depends on NET
+	select PROT_TCP if NET_LEGACY
+	select PROT_TCP_LWIP if NET_LWIP
 	select FASTBOOT
 	bool "Enable fastboot protocol over TCP"
 	help
diff --git a/include/net/fastboot_tcp.h b/include/net/fastboot_tcp.h
index 6cf29d52e93..eb2da377354 100644
--- a/include/net/fastboot_tcp.h
+++ b/include/net/fastboot_tcp.h
@@ -6,9 +6,19 @@
 #ifndef __NET_FASTBOOT_TCP_H__
 #define __NET_FASTBOOT_TCP_H__
 
+#define FASTBOOT_TCP_PORT	5554
+
 /**
- * Wait for incoming tcp fastboot comands.
+ * Wait for incoming TCP Fastboot commands.
  */
 void fastboot_tcp_start_server(void);
 
+/**
+ * fastboot_tcp_run() - Run the TCP Fastboot server using lwIP
+ *
+ * Return: 0 when the server exits for a boot, continue, or reboot command, or
+ * a negative error code
+ */
+int fastboot_tcp_run(void);
+
 #endif /* __NET_FASTBOOT_TCP_H__ */
diff --git a/net/fastboot_tcp.c b/net/fastboot_tcp.c
index 5c16e59f4e9..059215f8a7a 100644
--- a/net/fastboot_tcp.c
+++ b/net/fastboot_tcp.c
@@ -10,8 +10,6 @@
 #include <net/tcp.h>
 #include <linux/kernel.h>
 
-#define FASTBOOT_TCP_PORT	5554
-
 static const unsigned short handshake_length = 4;
 static const uchar *handshake = "FB01";
 
diff --git a/net/lwip/Makefile b/net/lwip/Makefile
index 6fc9f3ed507..b63ec7d6b56 100644
--- a/net/lwip/Makefile
+++ b/net/lwip/Makefile
@@ -18,6 +18,7 @@ obj-$(CONFIG_CMD_TFTPBOOT) += tftp.o
 obj-$(CONFIG_WGET) += wget.o
 obj-$(CONFIG_CMD_WOL) += wol.o
 obj-$(CONFIG_$(PHASE_)UDP_FUNCTION_FASTBOOT) += fastboot_udp.o
+obj-$(CONFIG_$(PHASE_)TCP_FUNCTION_FASTBOOT) += fastboot_tcp.o
 
 ifeq (y,$(CONFIG_WGET_BUILTIN_CACERT))
 $(obj)/builtin_cacert.c: $(CONFIG_WGET_BUILTIN_CACERT_PATH:"%"=%) FORCE
diff --git a/net/lwip/fastboot_tcp.c b/net/lwip/fastboot_tcp.c
new file mode 100644
index 00000000000..0c50c33545d
--- /dev/null
+++ b/net/lwip/fastboot_tcp.c
@@ -0,0 +1,313 @@
+// SPDX-License-Identifier: BSD-2-Clause
+
+#include <console.h>
+#include <fastboot.h>
+#include <fastboot-internal.h>
+#include <net.h>
+#include <asm/unaligned.h>
+#include <net/fastboot_tcp.h>
+#include <linux/ctype.h>
+#include <lwip/tcp.h>
+#include "fastboot-lwip.h"
+
+#define FASTBOOT_TCP_MAX_COMMAND_SIZE	4096
+
+enum input_phase {
+	HANDSHAKE,
+	LENGTH,
+	COMMAND,
+	DISCARD_COMMAND,
+	DOWNLOAD,
+};
+
+struct fastboot_conn {
+	struct tcp_pcb *pcb;
+	struct pbuf *rx;
+	enum input_phase phase;
+	u64 remaining;
+	unsigned int used;
+	u8 header[sizeof(u64)];
+	char command[FASTBOOT_COMMAND_LEN];
+	char response[FASTBOOT_RESPONSE_LEN];
+	unsigned int outstanding;
+	int action;
+	int multi;
+	bool downloading;
+	bool handshake_reply;
+	bool peer_closed;
+};
+
+static void reset_connection(struct fastboot_conn *conn)
+{
+	if (conn->downloading)
+		fastboot_download_reset();
+	if (conn->rx)
+		pbuf_free(conn->rx);
+	memset(conn, 0, sizeof(*conn));
+}
+
+static void connection_lost(void *arg, err_t err)
+{
+	struct fastboot_conn *conn = arg;
+
+	/* A command may poll the network while consuming the current pbuf. */
+	conn->pcb = NULL;
+	conn->peer_closed = true;
+}
+
+static void disconnect(struct fastboot_conn *conn, bool graceful)
+{
+	struct tcp_pcb *pcb = conn->pcb;
+
+	tcp_arg(pcb, NULL);
+	tcp_sent(pcb, NULL);
+	tcp_err(pcb, NULL);
+	tcp_recv(pcb, NULL);
+	if (!graceful || tcp_close(pcb) != ERR_OK)
+		tcp_abort(pcb);
+	reset_connection(conn);
+}
+
+static err_t received(void *arg, struct tcp_pcb *pcb, struct pbuf *p, err_t err)
+{
+	struct fastboot_conn *conn = arg;
+
+	if (!p) {
+		conn->peer_closed = true;
+	} else if (conn->rx) {
+		/* pbuf chains have a 16-bit total length. */
+		if (p->tot_len > 0xffff - conn->rx->tot_len)
+			return ERR_MEM;
+		pbuf_cat(conn->rx, p);
+	} else {
+		conn->rx = p;
+	}
+
+	return ERR_OK;
+}
+
+static err_t sent(void *arg, struct tcp_pcb *pcb, u16_t len)
+{
+	struct fastboot_conn *conn = arg;
+
+	conn->outstanding -= len;
+	return ERR_OK;
+}
+
+static err_t accept_client(void *arg, struct tcp_pcb *pcb, err_t err)
+{
+	struct fastboot_conn *conn = arg;
+
+	if (!pcb)
+		return ERR_VAL;
+	if (conn->pcb || conn->peer_closed) {
+		tcp_abort(pcb);
+		return ERR_ABRT;
+	}
+	conn->pcb = pcb;
+	conn->action = -1;
+	conn->multi = -1;
+	conn->handshake_reply = true;
+	tcp_arg(pcb, conn);
+	tcp_recv(pcb, received);
+	tcp_sent(pcb, sent);
+	tcp_err(pcb, connection_lost);
+	return ERR_OK;
+}
+
+static int send_reply(struct fastboot_conn *conn)
+{
+	u8 packet[sizeof(u64) + FASTBOOT_RESPONSE_LEN];
+	unsigned int len;
+	err_t err;
+
+	if (conn->handshake_reply) {
+		memcpy(packet, "FB01", 4);
+		len = 4;
+	} else {
+		len = strlen(conn->response);
+		put_unaligned_be64(len, packet);
+		memcpy(packet + sizeof(u64), conn->response, len);
+		len += sizeof(u64);
+	}
+	err = tcp_write(conn->pcb, packet, len, TCP_WRITE_FLAG_COPY);
+	if (err == ERR_MEM)
+		return 0;	/* Retry after polling for acknowledgments. */
+	if (err != ERR_OK)
+		return -EIO;
+	conn->outstanding += len;
+	conn->handshake_reply = false;
+	conn->response[0] = '\0';
+	tcp_output(conn->pcb);
+	return 0;
+}
+
+static void run_command_frame(struct fastboot_conn *conn)
+{
+	int cmd;
+
+	conn->command[conn->used] = '\0';
+	cmd = fastboot_handle_command(conn->command, conn->response);
+	if (!strncmp(conn->response, FASTBOOT_MULTIRESPONSE_START, 4)) {
+		conn->multi = cmd;
+		conn->response[0] = '\0';
+	} else if (cmd == FASTBOOT_COMMAND_DOWNLOAD && !strncmp(conn->response, "DATA", 4)) {
+		conn->downloading = true;
+	} else if (fastboot_is_boot_command(cmd) && !strncmp(conn->response, "OKAY", 4)) {
+		conn->action = cmd;
+	}
+}
+
+static int process_input(struct fastboot_conn *conn)
+{
+	struct pbuf *p = conn->rx;
+	unsigned int len = p->len;
+	unsigned int need;
+
+	if (!len) {
+		conn->rx = p->next;
+		p->next = NULL;
+		pbuf_free(p);
+		return 0;
+	}
+
+	switch (conn->phase) {
+	case HANDSHAKE:
+	case LENGTH:
+		need = conn->phase == HANDSHAKE ? 4 : sizeof(u64);
+		len = min(len, need - conn->used);
+		memcpy(conn->header + conn->used, p->payload, len);
+		conn->used += len;
+		if (conn->used != need)
+			break;
+		if (conn->phase == HANDSHAKE) {
+			if (memcmp(conn->header, "FB", 2) || !isdigit(conn->header[2]) ||
+			    !isdigit(conn->header[3]) || !memcmp(conn->header + 2, "00", 2))
+				return -EPROTO;
+			conn->phase = LENGTH;
+		} else {
+			conn->remaining = get_unaligned_be64(conn->header);
+			if (!conn->remaining && !conn->downloading)
+				return -EPROTO;
+			if (conn->remaining && conn->downloading) {
+				if (conn->remaining > fastboot_data_remaining())
+					return -EMSGSIZE;
+				conn->phase = DOWNLOAD;
+			} else if (conn->remaining) {
+				if (conn->remaining > FASTBOOT_TCP_MAX_COMMAND_SIZE)
+					return -EMSGSIZE;
+				conn->phase = conn->remaining >= sizeof(conn->command) ?
+					DISCARD_COMMAND : COMMAND;
+			}
+		}
+		conn->used = 0;
+		break;
+	case COMMAND:
+	case DISCARD_COMMAND:
+	case DOWNLOAD:
+		len = min_t(u64, len, conn->remaining);
+		conn->remaining -= len;
+		if (conn->phase == COMMAND) {
+			memcpy(conn->command + conn->used, p->payload, len);
+			conn->used += len;
+			if (!conn->remaining)
+				run_command_frame(conn);
+		} else if (conn->phase == DOWNLOAD) {
+			fastboot_data_download(p->payload, len, conn->response);
+			if (!fastboot_data_remaining()) {
+				fastboot_data_complete(conn->response);
+				conn->downloading = false;
+			}
+		} else if (!conn->remaining) {
+			fastboot_fail("Fastboot command too long", conn->response);
+		}
+		if (!conn->remaining) {
+			conn->phase = LENGTH;
+			conn->used = 0;
+		}
+		break;
+	}
+	conn->rx = pbuf_free_header(p, len);
+	if (conn->pcb)
+		tcp_recved(conn->pcb, len);
+	return 0;
+}
+
+int fastboot_tcp_run(void)
+{
+	struct fastboot_conn conn = {};
+	struct net_lwip_ctx net = {};
+	struct tcp_pcb *pcb, *listener;
+	const ip_addr_t *addr;
+	int action = -1;
+	int ret;
+
+	ret = net_lwip_start(&net, NET_LWIP_ADDR_ENV_STRICT);
+	if (ret)
+		return ret;
+	addr = fastboot_listen_addr(&net);
+	pcb = tcp_new_ip_type(IP_GET_TYPE(addr));
+	if (!pcb) {
+		ret = -ENOMEM;
+		goto out;
+	}
+	tcp_bind_netif(pcb, net.netif);
+	if (tcp_bind(pcb, addr, FASTBOOT_TCP_PORT) != ERR_OK) {
+		ret = -EADDRINUSE;
+		goto close;
+	}
+	listener = tcp_listen(pcb);
+	if (!listener) {
+		ret = -ENOMEM;
+		goto close;
+	}
+	pcb = listener;
+	tcp_arg(listener, &conn);
+	tcp_accept(listener, accept_client);
+	printf("Listening for fastboot on TCP port %u\n", FASTBOOT_TCP_PORT);
+	for (;;) {
+		if (ctrlc()) {
+			ret = -EINTR;
+			break;
+		}
+		ret = net_lwip_poll();
+		if (ret < 0)
+			break;
+		if (!conn.pcb) {
+			if (conn.peer_closed)
+				reset_connection(&conn);
+			continue;
+		}
+		if (conn.handshake_reply || conn.response[0]) {
+			if (send_reply(&conn))
+				disconnect(&conn, false);
+		} else if (conn.multi >= 0) {
+			fastboot_multiresponse(conn.multi, conn.response);
+			if (strncmp(conn.response, "INFO", 4))
+				conn.multi = -1;
+		} else if (conn.action >= 0) {
+			if (!conn.outstanding) {
+				action = conn.action;
+				disconnect(&conn, true);
+				ret = 0;
+				break;
+			}
+		} else if (conn.rx) {
+			if (process_input(&conn) && conn.pcb)
+				disconnect(&conn, false);
+		} else if (conn.peer_closed) {
+			disconnect(&conn, true);
+		}
+	}
+	if (conn.pcb)
+		disconnect(&conn, false);
+	else
+		reset_connection(&conn);
+close:
+	tcp_close(pcb);
+out:
+	net_lwip_stop(&net);
+	if (action >= 0)
+		fastboot_handle_boot(action, true);
+	return ret;
+}

-- 
2.53.0

