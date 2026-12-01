Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13878606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 21:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DDI9COd5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sehqqgfx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E0E1E81ECE;
	Tue,  1 Dec 2026 21:33:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pAOd4aVPjSye; Tue,  1 Dec 2026 21:33:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4E4C481EE6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796160827;
	b=L7nZVVH8R+0A5JVgkn/K5VhGdmtlUaP4F1w4bGiPE3fiV+g5wX0Kaw0UPFhlXFjmNFIh
	 GZk+oIZxdGaOZDpbjPKxBLu02tTGaVRRZIcwEkoN0y0V30SQs5Wkum5uqYg3K1wlMh79n
	 5i6pJ9XO57GYcOWBd9YD4EDfTCdWJIU6h05GFUCuayGCt+GzLx109AZ41f1rbgU8210rH
	 b5XlVyaT6H8Uu96+a/sKzxW3ULRDEGtmEQ4wn/McU4H0WgnrqRX0d592T5iuqr8oCsmuh
	 4IjR6MSlJxX2tDivBPqMeJX5By3a9DKHxWVu6ud8n+51nDeoMBAKnlOdT6xO6qZ3MFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796160827;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=w5KZBgbavQZGKY1pAtGzVsrd8phydlgdcsplAEEbYYs=;
	b=tdDJvxDzl8ujjw34BadQ49fgU0jVYIwEv2z6qlm6FQopgCbqWXvCXKA6ec3Mc+mEf1na
	 oeMqBetYC1bHzQdPg5IDtPwya6sn607BCRS0tgH/GORpWqxPUHDGokgMw48rvCDnOHbAK
	 3ce6cGgVpMxCRumROqdtZcQycm+di47rYtHoB9gsfm+/vc5XqsEquv82qsN8h6b+4sDsH
	 KshzSNKVmC5it0mm0lcCBC4IQceYPq0A9b2hPix7u7mMWz8XfoRJJQmNfeLa+cFsxIFSf
	 s4vU3sjbrlUgy2RgFx69SBnmJA3jTlC+X+MmPs7CPtM6/ZBbxaCzmAA9nTPU4T6MQ6A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796160827;
	bh=w5KZBgbavQZGKY1pAtGzVsrd8phydlgdcsplAEEbYYs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DDI9COd5149dfPm6LMrLm5XRDPOIlkSl4N0gW0Ie6OaTifBS82+dsybyW98M1bsCB
	 o9t+fu1LNHA19aLuzcqDzAyt4UmVK/Dys+FGXhIuUdEGqsTYYbA3+kNU6iFlaaC1NH
	 /UjbEjeFBmPG90z1mCFNQ3a+f/2cDI4pO6VcBkM9ZicDXtSg50OBfIUgbJasLhmRZt
	 8zUYpbe0Vi2hLWDQ4TPxi1Web17N43LdkmSEZjL15kVtMpikYBppiVzsjPTaOeGwBl
	 2w9OgXqjLmkBTlaJR/yjbR4nHx1X5S5JsdU7VQ2QVLNOKrS5kzNRB8y44bkg4utT4f
	 kbTiCX8Aqda6Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4E4C481EE6;
	Tue,  1 Dec 2026 21:33:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DA8BF472
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9EABC4016B
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pSXqHwKAUFMA for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 21:33:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 62BBC4008A
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2a; helo=mail-oo1-xc2a.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Sehqqgfx
Received: from mail-oo1-xc2a.google.com (mail-oo1-xc2a.google.com
 [IPv6:2607:f8b0:4864:20::c2a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 62BBC4008A
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:31 +0000 (UTC)
Received: by mail-oo1-xc2a.google.com with SMTP id
 006d021491bc7-702dedeb70dso7129830eaf.1
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 13:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796160810; x=1796765610;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=w5KZBgbavQZGKY1pAtGzVsrd8phydlgdcsplAEEbYYs=;
 b=SehqqgfxWfNxuqhNAYmzBO+BKRht+UjDtxpIHpThUWBiOegyNebgzrFbfAVHQdSqGh
 Zx0+cFmOycqdtagNFGnOYfHC8mpdhMFichVFXEieWvpiDXtKRV4osWRMlaNcz1rTNP87
 tuYVNyct/9MeYEPv8yiZLCsv9T4XFGrPT5PQzCz9oLRyWZu7mbEUu9iFYVjkJ6Jx2r3+
 0JSHxL3ZHJdSEMe8hr8eQPL4NUtEqtkFXdxZLMTbKkzhCEO88EKmbNcRZZIcYPQd6uoX
 N2QoXfkkQ2cw9Gt5/4emhgXQMGBjDsav4kNPLhQaUIxy0HfuEGWxOIIqmT5g8rdWgU/F
 iwqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796160810; x=1796765610;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=w5KZBgbavQZGKY1pAtGzVsrd8phydlgdcsplAEEbYYs=;
 b=N8qQYVX6run2jdVb6vDDB2g64mStShY6wWrgTcCW9SHIwPYo5b7u4y97pdkVY73YJM
 rh54++rYZ2iQ0Kmcs39L+paOfwu6wqT25xCSoM19j9y4FEVi6wcOUDhmIW5VxOwiyK0+
 jmujz94nCYSeUKYnM+rkNAWY9tDWyOoEj2ZgQZrmvg37ssS4Vv6XvkdNzlDiYuZg5ct3
 x3PczJQiRxUrQKC9u9s/ptQ3fzl1K+4LkfFMhGHrTGwspk+Q3NH0tzz/7c0YcGD1lY8V
 d44A+oBqTevNDH3mQVs6YqJ9jtLCim345bMcuJL8zL6zPsPhIbBflRfc2bTtPoybbPMO
 t0zg==
X-Gm-Message-State: APuU4Z8P5cx0PoFBEedwASsxwBIo2DMxjpeoEg+UsBrA/UC/U++/PSq9
 Aqcb2qB84YM9egs5sUglnm5SnvCkcZuP//UpLDOaOHamhqYHpzCbg5PJ
X-Gm-Gg: AZFdTZdhYEiodWsX7Jh6qR4oxUyHmMiAHMkMWnCdHWi9PAuRBm16jthhx99NtsxOTmE
 QNImymgdbcpVuHtnAlcNL8umbf9g0+x8zBIfUzJ2qGz2r7Sh+pFZ9XtA47qAtnOrZuWHqxgqxYG
 7wCxDnLs9279iO4+qUuHJoExsIc6jBNFoIQSeMZcEQCQ0ldc+PmASccpQdGN6NwjIw4wsgfrh0o
 GvhJYSFuEhC13THpw43euK6eh+4/1wdH1d2YoLxQ3YH11J9ACT6UopzcxdFoae2O/Hh3QHjYifa
 WBgErxdZHvbvz4bSf5cnf3CkIo+mc5UHFlwbKGumtfQtFH8aMCmQ3QC/C44cPzMMuZwQjvxLgjW
 Tz8F2P20neUro82bvBiiq+4q2LyCw3iDXM0v9I1+9/ti0Gpf91jEJMRcJ2Hz+8ug+5hWARVYXac
 7uTDogAvSgbCdG0OrPYVmH9rUwn3y3h6LfFjKirQS6MrFUI9l95UDgxGYzXfpPesaIu7+TNgSYj
 7eZI+d9z+0R1GEkgSfnre6IKvvVMmVCe+FhMoKUzYsVz1E2a98ys2gd/iuBfh4cNXpSJafuvHRR
 RDyOn65LTft6KixYISFjs010X4JEZPJGY4DFyM+ou8UA2wC29d0Pn1mUZbq6+SZzusaGj9Difbg
 aSuvk7ZBaTK4c8Pfr5iIN2SLRxhNLA6ZoXoUvc8Rx5oPnVOOGFtYoa/U+YMqHvkyK1FAR6x5Wbw
 EBL7YFmmHSLABRy+HXxNt877XrebfAEb1KvUbL29XfdvzDzTsPSyBs0Q==
X-Received: by 2002:a05:6820:5709:20b0:71a:f794:49be with SMTP id
 006d021491bc7-71b395bc025mr24078997eaf.87.1796160810137; 
 Tue, 01 Dec 2026 13:33:30 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8639242b7eesm11415237a34.24.2026.12.01.13.33.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 13:33:29 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 01 Dec 2026 14:32:51 -0700
Subject: [PATCH v3 10/11] net: lwip: add TCP Fastboot server
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-submit-lwip-fastboot-v1-v3-10-bcde28f6d2f2@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the lwIP TCP transport for Fastboot commands and downloads, and
select it from the fastboot command when enabled.

A TCP frame can contain a command larger than the local buffer but
within the protocol limit. Consume the complete frame and reply FAIL so
the stream remains usable for the next command. Reject lengths above
the protocol limit as malformed.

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
index 3c3aabe26f5..1cd7888b1b8 100644
--- a/drivers/fastboot/Kconfig
+++ b/drivers/fastboot/Kconfig
@@ -44,7 +44,9 @@ config UDP_FUNCTION_FASTBOOT_PORT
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

