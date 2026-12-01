Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2805C606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 21:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DbjBFj7M;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EA3SXZV2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C536D81F2B;
	Tue,  1 Dec 2026 21:33:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j4aLnT4Ty_zj; Tue,  1 Dec 2026 21:33:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4F9B281F0F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796160824;
	b=BToEEt6AG1hc0Wo3MbHzI5ahDZrMLqjMBn8WXympdkwjmAUBTmJAoF5bA3fwMUeJXP+e
	 zWANCLjsnhRT6I+nSSXQDFIWNvK0ORXaxudaYsUGA2aJtmm65bcJaJi/AHErnCOd5Pdqn
	 rqhdsqHB3llB55hqHF/y0bEMGq5b6QpDdQ17xQnw6wYjhpgVUa0YkS+m5LwEBWkX7+Lxk
	 GCKkr4WVaX+F0f8s2Ptu/MOV9XAFA1Up7EMqV16G/G/9DVkgbsw2QKz5O9Qo43IAx+aSn
	 R1SSI3ZsvVx6sEfKMrds6JopXS7qmO/4PT3lgjmCe9V0vS0JmW46dzVhsmIMh1jArDA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796160824;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=c8aoilJOfjiv9camy8SsX0mhS+GoNUpG+yj2qsksqkA=;
	b=V+OQPhLP4owXtyo8fc3qjR6wRUUsZBqbXLOnYTBOi8qe8SWCpXi+MVGcphAVlz6yfovz
	 iDxqiir+4BaLJzavEl6UWNkiI0PskTnvaSDc60smGvPZJ/edunvg4+ZmN/4dGsMz6aKJt
	 ysxFdQWUY/MUEl7e4fdCn2I5NeHEFo1Q8yAl4iQq7IPr9fTLr+YaHA/EdJ3L4kj9sm9QS
	 jCkG4EwuNTKZuwQDd9Ok086Tvm+Nc90xGIoK7UbVRwE4x0X54ghxFsOiBSExe8LKlDqDV
	 SxbxbGSzNjotC/t+rk87kPPy6TZ9oMibZp0vPqoWyjrXg3z2XCKrhJ4dhOtZn7Z3QdQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796160824;
	bh=c8aoilJOfjiv9camy8SsX0mhS+GoNUpG+yj2qsksqkA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DbjBFj7MaCTn2IuWOA5hp7PYwPQgUQuQ6nY9mnbP+bQ4Q5M3HBZ9T4c9d9IwPnoz1
	 TBxmzcyFlblA+P4GXYack/0TctZUr3voCm8QUKsnkBZakFdRDB+0OCv85pyaLiFV9q
	 pTp4Rc1CSGkRcpXdPsqEJ04lvXyQpOZBNYhzDEkw+mWW4JcYpu44nQUtxcmx7AsnYH
	 NYqqL5IrZyO3y3wrQCchB1wd5QXab4ctOCr9Y8qOSFGMxX6rG3kHvP1Nni8Lj+kE9x
	 xXpz6i7tpyMgNpHoSYya1aXJZ396+tvcs7H2QbYmJ5++osC3HrcMX4HaRiaxKuZ6pa
	 6O6MSVmswTAUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4F9B281F0F;
	Tue,  1 Dec 2026 21:33:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 61536325
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5EB5F608D5
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PCJGPyuchXNZ for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 21:33:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 520716089F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32e; helo=mail-ot1-x32e.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=EA3SXZV2
Received: from mail-ot1-x32e.google.com (mail-ot1-x32e.google.com
 [IPv6:2607:f8b0:4864:20::32e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 520716089F
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:29 +0000 (UTC)
Received: by mail-ot1-x32e.google.com with SMTP id
 46e09a7af769-85ac281604dso6346962a34.0
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 13:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796160809; x=1796765609;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=c8aoilJOfjiv9camy8SsX0mhS+GoNUpG+yj2qsksqkA=;
 b=EA3SXZV2O1zz6deKGxodkRCvmB4MVUr+s0O01SEz0uO8HmSyWm2HihxwwfLqnR4f34
 HIZQubs6GgoUpc4+gAqrLTdctMdstHTyUFk4oxFXAIdjIDDKcr5xLJefDIuUP2GOa3NY
 CFhk9RwRTQZV3gcID5hwwyr4BW557j51XGTqtJcCQgnVeT79QRNHDMEWr8fSOvt71u/f
 JCJq9MBtRsSPfAolPZO6sPCQWXBnQedDr6YqPMdADBfYy53v77LvlsZ7W95SNcNLftkB
 IQwac5ESAxG/J5V+z3c+R+jLtXrCI3NnMe4n3uRMnjbY1A2RtUq1Fql6wpL8+gmlh8RS
 tEXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796160809; x=1796765609;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=c8aoilJOfjiv9camy8SsX0mhS+GoNUpG+yj2qsksqkA=;
 b=pX8eg89mG0dA43mwX0Ma80TlM0iAFLyzSJXNs9gsYNwMPFUBDTeS2EWj1K6Q1RC6VE
 QE77Qvs+dyYUwCzRvorLDLKMYEX/aFkkrQtyqD9zilVtTQ895hHFTZlbDEXyOGowmPPM
 Jdo4Y2VhjcCdOtJTvysFHYKcrF37uqyQIt8baAUOQu9XrnqPAPJ+XaqFhL1SIoz92YuH
 FqywYa35WJEtDSaCk+z9enGcFh5ZT1ZjhYi6tB3O0tgnXB+KC7aWyTDP3eE3MfGTiA3l
 hYhDFj5lMb6QnnD7lPiAxLrAtO4T+DmAL1wf4sH9JQpmJJIVhnv2mBbmlv2MRt1gKaRD
 x0EQ==
X-Gm-Message-State: APuU4Z+IR5SSPnDJxTkfIJsRR/C5Ef9ze2sgdIlSzzdFlOe3S3xgA3nL
 ICfn9s5ZKSUQrSy+qE3iLcx3vwsi6bz0OYVtGiZizm+47knlS5Vx8/P/
X-Gm-Gg: AZFdTZcmoBq5GKyqKaO2Cw4aHWDss6NQ4LUvUvW2aYjHoaQohZbT1JJINYZcbHAAvrS
 eoRAjLw8gayTycog94GL8gNWbTFJh7IatAlGRQt2+in+YXJsT1lIaKnKdFSUe8QGr8eMvousOak
 EYlhUgOxzU8NS9C98qJUcGxu0fUV661aEQH1kVWHUSTG3/FAtA+FeNxsYCiZjAcHxLuP93+b/It
 vLL4XX09/ig20s4NGsvlpaqFG0ppL3wyIaI4KIRCKCqDrzbRCqedS0eJyaKn8f7laeMxsXsPu0h
 yJhdJ9CKwDK2vWiq7H6vygkmPoaLOJNucwvs8jjCG5fk6IJ1Y5M4UMULeq+q3P39Q3yxxIFYOh4
 QE3BFRN2Pg2uyMwVYzqK55CZptCSGFXMqCERkNZ4PDVj5JJvJYJU59vXTNnGVdS9DVHIZnreLFq
 V2S6Ut3okz0sAwyM4fPzoRnIgjdIrE0aZ62HUMHPvDjFsflftLUSCGelC8dJ8hb2ng7Z9ldeKKF
 iWWvGbS/KsbZ/UoV/uXcfzsUsIMfHSPocWM56yDQDq76zMxAPypcut5+Bgev7FHimKRGCcWQIgR
 65zCW/8EhCplccUTq5SqCEl0mQm3Sa4xMEanh1fjmTX543QgRHG1/2IDabSmqIsbijs7SI4bcxa
 QcmvLfTvSQZpWQM9c3KSHuy+BXLhSRQgCcFHrYySepQthtmv6/DmfOWvQuY78IK5F0vcoe92/Tk
 e2qigAgV8NeljKcO/X5lpMBfg+iVVnoo/+auuiMRL3zRCq3C/lsu2xFA==
X-Received: by 2002:a05:6830:25d1:b0:862:9993:2d1a with SMTP id
 46e09a7af769-86315a0bc62mr38323500a34.26.1796160808892; 
 Tue, 01 Dec 2026 13:33:28 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8639242b7eesm11415237a34.24.2026.12.01.13.33.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 13:33:28 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 01 Dec 2026 14:32:50 -0700
Subject: [PATCH v3 09/11] net: lwip: add UDP Fastboot server
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-submit-lwip-fastboot-v1-v3-9-bcde28f6d2f2@gmail.com>
References: <20261201-submit-lwip-fastboot-v1-v3-0-bcde28f6d2f2@gmail.com>
In-Reply-To: <20261201-submit-lwip-fastboot-v1-v3-0-bcde28f6d2f2@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
index e987fca5c5d..7ee38bb9a30 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1046,6 +1046,8 @@ F:	drivers/usb/gadget/f_fastboot.c
 F:	net/fastboot-udp-common.c
 F:	net/fastboot_tcp.c
 F:	net/fastboot_udp.c
+F:	net/lwip/fastboot-lwip.h
+F:	net/lwip/fastboot_udp.c
 F:	test/dm/fastboot.c
 F:	test/dm/fastboot_udp.c
 
diff --git a/cmd/fastboot.c b/cmd/fastboot.c
index 795c3138cbb..baa73d9ee4c 100644
--- a/cmd/fastboot.c
+++ b/cmd/fastboot.c
@@ -10,11 +10,11 @@
 #include <env.h>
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
@@ -26,7 +26,8 @@ static int do_fastboot_udp(int argc, char *const argv[],
 	}
 
 	fastboot_init((void *)buf_addr, buf_size);
-	err = net_loop(FASTBOOT_UDP);
+	err = CONFIG_IS_ENABLED(NET_LEGACY, (net_loop(FASTBOOT_UDP)),
+			       (fastboot_udp_run()));
 
 	if (err < 0) {
 		printf("fastboot udp error: %d\n", err);
@@ -36,6 +37,7 @@ static int do_fastboot_udp(int argc, char *const argv[],
 	return CMD_RET_SUCCESS;
 }
 
+#if CONFIG_IS_ENABLED(NET_LEGACY)
 static int do_fastboot_tcp(int argc, char *const argv[],
 			   uintptr_t buf_addr, size_t buf_size)
 {
@@ -128,9 +130,9 @@ NXTARG:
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
index b56cd4fafb3..3c3aabe26f5 100644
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
index ad385516700..f529532887e 100644
--- a/net/Makefile
+++ b/net/Makefile
@@ -22,7 +22,7 @@ obj-$(CONFIG_CMD_PCAP) += pcap.o
 obj-$(CONFIG_CMD_RARP) += rarp.o
 obj-$(CONFIG_CMD_SNTP) += sntp.o
 obj-$(CONFIG_CMD_TFTPBOOT) += tftp.o
-obj-$(CONFIG_$(PHASE_)UDP_FUNCTION_FASTBOOT)  += fastboot_udp.o fastboot-udp-common.o
+obj-$(CONFIG_$(PHASE_)UDP_FUNCTION_FASTBOOT)  += fastboot_udp.o
 obj-$(CONFIG_$(PHASE_)TCP_FUNCTION_FASTBOOT)  += fastboot_tcp.o
 obj-$(CONFIG_CMD_WOL)  += wol.o
 obj-$(CONFIG_PROT_UDP) += udp.o
@@ -47,6 +47,7 @@ obj-$(CONFIG_CMD_NFS)  += nfs-common.o
 obj-$(CONFIG_$(PHASE_)DM_ETH) += eth_common.o
 obj-$(CONFIG_CMD_WOL) += wol-common.o
 obj-y += net-common.o
+obj-$(CONFIG_$(PHASE_)UDP_FUNCTION_FASTBOOT) += fastboot-udp-common.o
 endif
 
 obj-$(CONFIG_$(PHASE_)NET_LWIP) += lwip/
diff --git a/net/lwip/Makefile b/net/lwip/Makefile
index 539092190e4..6fc9f3ed507 100644
--- a/net/lwip/Makefile
+++ b/net/lwip/Makefile
@@ -17,6 +17,7 @@ obj-$(CONFIG_$(PHASE_)CMD_RARP) += rarp.o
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

