Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E10606A31C
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 06:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JWX7flBM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aCSAsqd9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 143B860697;
	Sun, 29 Nov 2026 06:55:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GC-0msWTStQS; Sun, 29 Nov 2026 06:55:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D66A76068B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795935315;
	b=ikEdDV8+6Qb6/SbPVaXk5ogrxgwgWGMvntXxcXmxIqg7nzcpW6GcgYkmAAG0rLRNmJeo
	 zT93xVQgltPOQm1QzcVssSlYxJUDl2Qg1+lQ4wexhu0KAC56MKHxVRirFHS8Vx8svTRwk
	 zCeUSqpYCbmDlWgUQBPmMDDhcx81RW5ti+0HYslpftoxJk5EDmiunUM0E6zRphE5o+dyl
	 4+mL9Be7BuVq6gRplhQ6jy+6GhcCS99xZ8Jjlnnp5Rl4aTCk3ORYwwtZukhbve483rY+X
	 KsZQUbBELfN2kG7qJ4GIO6p92b5ibERgFWTPCKfXLdwNrQ4O/BP58+c5GS92cLDMpUg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795935315;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=Ml1xanWABmYlnxw0I/cbTib7psBaZvJA0Hp73rdNu1M=;
	b=kgDGaPnpIijoD6Tl7PmAKS8YE4NOJkjr4bveqbhGHQ5Hvaago0yuxCRiVuvGZS/FyV5F
	 RkGIZxZ88p/bIXx77NWyScIHeAXzxod99zX9hOvULE6Uoi5u/1mIWB7EJEWl7k6rSYImb
	 rBzwqEI9JTDW/ORRaobrd9XxczEzC97tLZblUz4WZ8G8xfjlJt2pk+MK60fOF20PdWhLO
	 sMG4fB7+GIzMOL+k8hHHN4sMEmu3qahUz4N6XGcdu3kk/Tqt6damX3OsS48eEHIPGvkib
	 BjndOnPaQguIcGqoAnq7k8hNT9M3qB2oBCC5sBIe+6/MZ+8po6rxBgJRinb4syM/AGQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795935315;
	bh=Ml1xanWABmYlnxw0I/cbTib7psBaZvJA0Hp73rdNu1M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JWX7flBMqIDXHTiCQrG/r9oXCwn1bBZLT1+mjEyqTA9YdUVXMm+ednSibMEXaBtAG
	 faVH/mupqEw2BkgBm7J3GazJ7aOgkhzXFJ6W/LPLYkEUJKDASZglcLkQxWbww47lvT
	 gXYqksWhxNg+p2J/SxIRdvAxiE9CRDGMqyVW5wT+yncX4F1wBo4UDp31qXvOSKd45Y
	 yAz+cQ4niWyP1bc/VydjZEBX8UE2gac/fF6bmoCQgy3CSJR90fOLJf7/LMcnvdiGrz
	 IsTRLzjj3yzUPIGarFCYvzRJMni0TlUeKK7OAJGShZhOiR2jvi96WMvT7TZnN7gbQx
	 DLTPS3eX8UCfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D66A76068B;
	Sun, 29 Nov 2026 06:55:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 45A26A0B
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:55:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 36A6680D50
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:55:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0_rWEngkL9RW for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 06:54:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CA75E80D80
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::330; helo=mail-ot1-x330.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=aCSAsqd9
Received: from mail-ot1-x330.google.com (mail-ot1-x330.google.com
 [IPv6:2607:f8b0:4864:20::330])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CA75E80D80
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:54:56 +0000 (UTC)
Received: by mail-ot1-x330.google.com with SMTP id
 46e09a7af769-86210f31496so5074274a34.2
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:54:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795935295; x=1796540095;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ml1xanWABmYlnxw0I/cbTib7psBaZvJA0Hp73rdNu1M=;
 b=aCSAsqd90/+rINgiu3Vj3LoS1ajFV+dHg9C0h9bhIOfPHxh4mR6TP35O7qvlj3fqJr
 BEFxbkRxbRrtjaCi+mE61m9yjzLxcarUX0/mqD97e3dheSNPUKZR0BG05Nl4JlSIhnbF
 VMRBseypmTj4DjXfeyTecen+J16e7YcvTKj0RSUhZVFBfKzO2YTMlgJfdwoRZhwrQ4So
 gyxcBGY36USnllw48JjGw9nxm3sTe8nHvW5Fbpmf/T/xQAZlgRsyBf06PDx+bEfiVkkx
 tndMIdRHVY/uFIjPuPxL/5OZi8TzeQpojbOGZwKhHG3EWYJ9LFoEfWwoa2nUKSN2uu0z
 YDXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795935295; x=1796540095;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ml1xanWABmYlnxw0I/cbTib7psBaZvJA0Hp73rdNu1M=;
 b=GEV3zHtex9xMGEPJFdHAmfXTd+kgmwmW1mBPj/0dSaDxVjKfB1ISltCjxYn9k6mudL
 K4TIzQ9bR77XvN96GF+KyfXEtnjkuzUJNu/f18kLsyr1pdOFN070NeeASdxnH+l1ILvI
 SsoYwqIOf+Shymlks3plfcDq3ppNIFeHrJ9LqLjj2YuurlGnLCta905daqWpdfv7cbDC
 IVD/aMph73phThunemqp6AlRAm3u7tRusDRFfrCIjuneCwfVnoPsv7+90W3/7fae8OCx
 kYL0dRlaL4ZHCDqyssrfWHDhgi+0mT0+mUQeikXl+7SXRpNCOQZeSK1cvv/8AnyFGwG9
 ahHA==
X-Gm-Message-State: APuU4Z9rJqgm9m3xXzgepW7JGrqzsgisX2oSt4e529JCNw+OWz9SrvI8
 MXZGM2Xpt4qd7jNzVNpSJm9Pr/Igl9AZi6nXnXO7PQcwVS9OsJcH7jXT
X-Gm-Gg: AZFdTZdzWCm+faARKuSgwvFRZ+4UYMtQbkMSuhL/9Xx53z58Ra8Te/e3rDOcai7qnRW
 TLaAzDntm+uG7KNLcwarEtEvNkjl+avZjiXRHihLqhKVr2RkYDqRLfCTd3pMTzYOa9la+409wAp
 b3MUaTZoqLb4dqO7rechlmeToQe3gotVGrsPeNvRAzshfvjlNxQ2Go6B7PHSAwUgvN0CVbAG8jB
 ekRNjyicvW78uwTmA4XJSMZlZTdcbAQCP1061ZnRlHHMLP3XTOpqCGtGSwh5/Ke9szFSOTlZ0XF
 7tgKeQ5H9ti66kDsUDJHGfyIJ9zxluq/V/JzTAH6qfVqSRSky+i4FYgvz3zQ21pHRqSyGrlTnCw
 OSD2jQSLLySyn0rieuBEvkvk1/3OJsyHAVTrmpe3lmf4WEmkxB3211qltbQLyUNUMF3f7YaXZus
 g5hS6YGiHOaRDtlGm+Rc1ygkc3avLsXKc6m1uf7xVixUwN0k96eHGPUm0XTeWNQwlgW1n4Pi6TM
 UTekhGoV1k8ALdS2udobcsN0hepIcEKLZhNSUCBVFeLC6w40rpUMMiTtGpW3jUVOogeeHnM/b2i
 YGNVro2/G79zMbl38rD1DqHjpN2kmx5AsBnVBhB2c2P5mmpEvPkEJlp4ySfPMywueBepYXWmjL6
 H9uoInIcZCbMoKN8yWsJRva+P3JLiaKobZpMfP7iowqUqmM22xYiaXKcFxW7a1CCTarUN6kPPqI
 bw8jEsyQ9rBzkBWC2G3tk1GuzWkf1KA4UmDLu5WM0sx/qybLj4HOef2rI=
X-Received: by 2002:a05:6808:c3d2:b0:4e9:3412:14ac with SMTP id
 5614622812f47-57a0af3421bmr31901389b6e.33.1795935295569; 
 Sat, 28 Nov 2026 22:54:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57a3485a164sm21001063b6e.10.2026.11.28.22.54.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 22:54:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 28 Nov 2026 23:54:40 -0700
Subject: [PATCH v2 09/11] net: lwip: add UDP Fastboot server
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-submit-lwip-fastboot-v1-v2-9-2cac7858b38f@gmail.com>
References: <20261128-submit-lwip-fastboot-v1-v2-0-2cac7858b38f@gmail.com>
In-Reply-To: <20261128-submit-lwip-fastboot-v1-v2-0-2cac7858b38f@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the lwIP UDP transport for the shared Fastboot protocol engine.
Enable the UDP Fastboot command with either network stack. Configure
IPv6 when the listener starts, so a host can connect without first
running another IPv6 command. IPv4 can serve requests while duplicate
address detection runs and remains available if IPv6 setup fails.

Mark replies as non-queueable while resolving a neighbor. Boot and
continue can stop networking after a successful send; if the reply
was not sent, the protocol engine keeps it available for
retransmission instead.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 MAINTAINERS                |   2 +
 cmd/fastboot.c             |   8 +--
 drivers/fastboot/Kconfig   |   4 +-
 include/net/fastboot_udp.h |   7 +++
 net/Makefile               |   3 +-
 net/lwip/Makefile          |   1 +
 net/lwip/fastboot-lwip.h   |  21 ++++++++
 net/lwip/fastboot_udp.c    | 120 +++++++++++++++++++++++++++++++++++++++++++++
 8 files changed, 161 insertions(+), 5 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index b28117bb433..13b4bcdad89 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1051,6 +1051,8 @@ F:	drivers/usb/gadget/f_fastboot.c
 F:	net/fastboot-udp-common.c
 F:	net/fastboot_tcp.c
 F:	net/fastboot_udp.c
+F:	net/lwip/fastboot-lwip.h
+F:	net/lwip/fastboot_udp.c
 F:	test/dm/fastboot.c
 F:	test/dm/fastboot_udp.c
 
diff --git a/cmd/fastboot.c b/cmd/fastboot.c
index ace877b6e28..6502c899c1d 100644
--- a/cmd/fastboot.c
+++ b/cmd/fastboot.c
@@ -9,11 +9,11 @@
 #include <command.h>
 #include <fastboot.h>
 #include <net.h>
+#include <net/fastboot_udp.h>
 #include <vsprintf.h>
 #include <linux/printk.h>
 #include <linux/stringify.h>
 
-#if CONFIG_IS_ENABLED(NET_LEGACY)
 static int do_fastboot_udp(int argc, char *const argv[],
 			   uintptr_t buf_addr, size_t buf_size)
 {
@@ -25,7 +25,8 @@ static int do_fastboot_udp(int argc, char *const argv[],
 	}
 
 	fastboot_init((void *)buf_addr, buf_size);
-	err = net_loop(FASTBOOT_UDP);
+	err = CONFIG_IS_ENABLED(NET_LEGACY, (net_loop(FASTBOOT_UDP)),
+			       (fastboot_udp_run()));
 
 	if (err < 0) {
 		printf("fastboot udp error: %d\n", err);
@@ -35,6 +36,7 @@ static int do_fastboot_udp(int argc, char *const argv[],
 	return CMD_RET_SUCCESS;
 }
 
+#if CONFIG_IS_ENABLED(NET_LEGACY)
 static int do_fastboot_tcp(int argc, char *const argv[],
 			   uintptr_t buf_addr, size_t buf_size)
 {
@@ -126,9 +128,9 @@ NXTARG:
 		return CMD_RET_USAGE;
 	}
 
-#if CONFIG_IS_ENABLED(NET_LEGACY)
 	if (!strcmp(argv[1], "udp"))
 		return do_fastboot_udp(argc, argv, buf_addr, buf_size);
+#if CONFIG_IS_ENABLED(NET_LEGACY)
 	if (!strcmp(argv[1], "tcp"))
 		return do_fastboot_tcp(argc, argv, buf_addr, buf_size);
 #endif
diff --git a/drivers/fastboot/Kconfig b/drivers/fastboot/Kconfig
index 9a5251d4b60..5160342e5d2 100644
--- a/drivers/fastboot/Kconfig
+++ b/drivers/fastboot/Kconfig
@@ -28,7 +28,9 @@ config USB_FUNCTION_FASTBOOT
 	  This enables the USB part of the fastboot gadget.
 
 config UDP_FUNCTION_FASTBOOT
-	depends on NET_LEGACY
+	depends on NET
+	select PROT_UDP if NET_LEGACY
+	select PROT_UDP_LWIP if NET_LWIP
 	select FASTBOOT
 	bool "Enable fastboot protocol over UDP"
 	help
diff --git a/include/net/fastboot_udp.h b/include/net/fastboot_udp.h
index 5a0a0f9c58a..c31eaa65310 100644
--- a/include/net/fastboot_udp.h
+++ b/include/net/fastboot_udp.h
@@ -51,4 +51,11 @@ int fastboot_udp_run_pending(void);
  */
 void fastboot_udp_poll(void);
 
+/**
+ * fastboot_udp_run() - Run the UDP Fastboot server using lwIP
+ *
+ * Return: 0 after a boot, continue or reboot command, or a negative error code
+ */
+int fastboot_udp_run(void);
+
 #endif /* __NET_FASTBOOT_H__ */
diff --git a/net/Makefile b/net/Makefile
index f79984ed586..d776370e18c 100644
--- a/net/Makefile
+++ b/net/Makefile
@@ -23,7 +23,7 @@ obj-$(CONFIG_CMD_PCAP) += pcap.o
 obj-$(CONFIG_CMD_RARP) += rarp.o
 obj-$(CONFIG_CMD_SNTP) += sntp.o
 obj-$(CONFIG_CMD_TFTPBOOT) += tftp.o
-obj-$(CONFIG_$(PHASE_)UDP_FUNCTION_FASTBOOT)  += fastboot_udp.o fastboot-udp-common.o
+obj-$(CONFIG_$(PHASE_)UDP_FUNCTION_FASTBOOT)  += fastboot_udp.o
 obj-$(CONFIG_$(PHASE_)TCP_FUNCTION_FASTBOOT)  += fastboot_tcp.o
 obj-$(CONFIG_CMD_WOL)  += wol.o
 obj-$(CONFIG_PROT_UDP) += udp.o
@@ -43,6 +43,7 @@ obj-$(CONFIG_$(PHASE_)DM_ETH) += eth-uclass.o
 obj-$(CONFIG_$(PHASE_)BOOTDEV_ETH) += eth_bootdev.o
 obj-$(CONFIG_DM_MDIO)  += mdio-uclass.o
 obj-$(CONFIG_DM_MDIO_MUX) += mdio-mux-uclass.o
+obj-$(CONFIG_$(PHASE_)UDP_FUNCTION_FASTBOOT) += fastboot-udp-common.o
 obj-$(CONFIG_CMD_NFS)  += nfs-common.o
 obj-$(CONFIG_$(PHASE_)DM_ETH) += eth_common.o
 obj-$(CONFIG_CMD_WOL) += wol-common.o
diff --git a/net/lwip/Makefile b/net/lwip/Makefile
index d72c5237410..c6e76fff78d 100644
--- a/net/lwip/Makefile
+++ b/net/lwip/Makefile
@@ -11,6 +11,7 @@ obj-$(CONFIG_CMD_NFS) += nfs.o
 obj-$(CONFIG_CMD_TFTPBOOT) += tftp.o
 obj-$(CONFIG_WGET) += wget.o
 obj-$(CONFIG_CMD_WOL) += wol.o
+obj-$(CONFIG_$(PHASE_)UDP_FUNCTION_FASTBOOT) += fastboot_udp.o
 
 ifeq (y,$(CONFIG_WGET_BUILTIN_CACERT))
 $(obj)/builtin_cacert.c: $(CONFIG_WGET_BUILTIN_CACERT_PATH:"%"=%) FORCE
diff --git a/net/lwip/fastboot-lwip.h b/net/lwip/fastboot-lwip.h
new file mode 100644
index 00000000000..5eb6e5fdba1
--- /dev/null
+++ b/net/lwip/fastboot-lwip.h
@@ -0,0 +1,21 @@
+/* SPDX-License-Identifier: BSD-2-Clause */
+#ifndef FASTBOOT_LWIP_H
+#define FASTBOOT_LWIP_H
+
+#include <log.h>
+#include <net.h>
+
+static inline const ip_addr_t *fastboot_listen_addr(struct net_lwip_ctx *net)
+{
+#if CONFIG_IS_ENABLED(IPV6)
+	int ret = net_lwip_ip6_init(net);
+
+	if (ret) {
+		log_warning("Fastboot: IPv6 setup failed (%d), listening on IPv4 only\n", ret);
+		return IP4_ADDR_ANY;
+	}
+#endif
+	return IP_ANY_TYPE;
+}
+
+#endif
diff --git a/net/lwip/fastboot_udp.c b/net/lwip/fastboot_udp.c
new file mode 100644
index 00000000000..fa929418d8d
--- /dev/null
+++ b/net/lwip/fastboot_udp.c
@@ -0,0 +1,120 @@
+// SPDX-License-Identifier: BSD-2-Clause
+
+#include <console.h>
+#include <fastboot.h>
+#include <net.h>
+#include <net/fastboot_udp.h>
+#include <lwip/udp.h>
+#include "fastboot-lwip.h"
+
+struct fastboot_peer {
+	ip_addr_t addr;
+	u16_t port;
+};
+
+static struct udp_pcb *server;
+static struct fastboot_peer client, sender;
+static struct pbuf *request;
+static u8 packet[FASTBOOT_UDP_PACKET_SIZE];
+
+static bool fastboot_udp_output(void *dest, const u8 *packet, unsigned int len)
+{
+	const struct fastboot_peer *peer = dest;
+	struct pbuf *p = pbuf_alloc(PBUF_TRANSPORT, len, PBUF_RAM);
+	err_t err = ERR_MEM;
+
+	if (p) {
+		p->flags |= PBUF_FLAG_NO_NEIGHBOR_QUEUE;
+		if (pbuf_take(p, packet, len) == ERR_OK)
+			err = udp_sendto(server, p, &peer->addr, peer->port);
+		pbuf_free(p);
+	}
+	return err == ERR_OK;
+}
+
+static void receive(void *arg, struct udp_pcb *pcb, struct pbuf *p,
+		    const ip_addr_t *addr, u16_t port)
+{
+	if (!request && p->tot_len <= FASTBOOT_UDP_PACKET_SIZE) {
+		ip_addr_copy(sender.addr, *addr);
+		sender.port = port;
+		request = p;
+		return;
+	}
+	pbuf_free(p);
+}
+
+static void fastboot_udp_process_request(void)
+{
+	bool same_peer;
+	u16_t len;
+
+	if (!request)
+		return;
+
+	len = request->tot_len;
+	same_peer = sender.port == client.port && ip_addr_cmp(&sender.addr, &client.addr);
+	if (pbuf_copy_partial(request, packet, len, 0) == len &&
+	    fastboot_udp_input(packet, len, &sender, same_peer))
+		client = sender;
+	pbuf_free(request);
+	request = NULL;
+}
+
+static void fastboot_udp_receive(void)
+{
+	if (net_lwip_poll() >= 0)
+		fastboot_udp_process_request();
+}
+
+int fastboot_udp_run(void)
+{
+	struct net_lwip_ctx net = {};
+	const ip_addr_t *addr;
+	int action = -1;
+	int ret;
+
+	if (server)
+		return -EBUSY;
+	ret = net_lwip_start(&net, NET_LWIP_ADDR_ENV_STRICT);
+	if (ret)
+		return ret;
+	addr = fastboot_listen_addr(&net);
+	server = udp_new_ip_type(IP_GET_TYPE(addr));
+	if (!server) {
+		ret = -ENOMEM;
+		goto out;
+	}
+	udp_bind_netif(server, net.netif);
+	if (udp_bind(server, addr, CONFIG_UDP_FUNCTION_FASTBOOT_PORT) != ERR_OK) {
+		ret = -EADDRINUSE;
+		goto out;
+	}
+	fastboot_udp_init(&client, fastboot_udp_output, fastboot_udp_receive);
+	udp_recv(server, receive, NULL);
+	printf("Listening for fastboot on UDP port %u\n", CONFIG_UDP_FUNCTION_FASTBOOT_PORT);
+	while (action < 0) {
+		if (ctrlc()) {
+			ret = -EINTR;
+			break;
+		}
+		ret = net_lwip_poll();
+		if (ret < 0)
+			break;
+		/* Command handlers can use the network, so run outside lwIP callbacks. */
+		fastboot_udp_process_request();
+		action = fastboot_udp_run_pending();
+	}
+out:
+	if (request) {
+		pbuf_free(request);
+		request = NULL;
+	}
+	if (server)
+		udp_remove(server);
+	server = NULL;
+	net_lwip_stop(&net);
+	if (action >= 0)
+		fastboot_handle_boot(action, true);
+	return min(ret, 0);
+}

-- 
2.53.0

