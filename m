Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA7D606A330
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 18:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BzDgwxCW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lBBiDgRp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 11370407D9;
	Mon,  7 Dec 2026 18:15:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vedSOF8ROaZx; Mon,  7 Dec 2026 18:15:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EF539408B3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796667301;
	b=tRZDa/4JiPeERn1hLK5AgPd2DuKkARKdXRwMBWOKGxraKivZTUvx4kwUWy7CwhWV9+aJ
	 5XRICtmXH0TXLwWm4uH/ElgGrKUqfyfjRMf6DrPMtmoBfiB+733GJM51cqcgB6QR2A/3H
	 AQh5cLGrmrXvuCFtNs61PMMtv8Pox5i+SOPBQJXaeATkgnnSZES38daGfao+SM3222Bw2
	 irP12cX+DCU04Jqth+KKgQP3NomKlu/wEAp10Xe8GbqMhVQOlnz0+iGGgonwn0jnjjhLZ
	 DeiINRqogdMbS6PFJnLgrspEYwOddktiXlTqI/VNrkg8mA7nhtlfYQWV1RkEjcYKxxw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796667301;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=WsZQRK5A8CSbLLzfdi2iuoD/tNblXFadOwlUGotoXdk=;
	b=plQPO32SAv/9DRG1jOBoYpy+lFVyhlRJ7mMZHIk/F8H1togskEcc7ZIxGYt1SMHpDD8m
	 Ylg2btnQ4244Xrw+mYU2YmM9oxbXo89oycPvZwqQ3op2gHC7RFflhepV2gkgs7QDbLXAc
	 AxEU2vYA4Gq638SPjqnSxQSY9at/bVzn6DWo/4EyMbq7xemJY0JOeFBJG0g9LyG2/PlEW
	 jio+cgKh2kUCr8gWvJlyYcSkvODJNGi+O2I65VidKln9uwNmjP6hHdHYruU16t7ushV0+
	 hQ1E/Fa33gMIoMOzXiqWsj4UEg2zCphfvudoba/HL/kdQFuaB+cDI2hX6PMmvz7lx5Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796667301;
	bh=WsZQRK5A8CSbLLzfdi2iuoD/tNblXFadOwlUGotoXdk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BzDgwxCWLXHxJ3WvVC+SzKt7/U17RGsgxMQci7olLari3sHmtH5XzmbAiK8LwLU9P
	 Sdb3HM6HyZRnftps9yYkkUFBbcv/5WWVzi3Jfmf9vXYImaREsrtg5Kd4obGy0LTsS+
	 z6kLXQX4twIxS69xAjkzmErvXeExuSwmHPDR0Zd1ZNvoEiC1whYk0iIV53sWWf1rEv
	 XLlnu5dir+j/AVstb8rWj7QbeMOEQDs9jFcVEeaOjuYJklc9vN7U5dMcisXa+ZlLye
	 b5QTu8e+oRLpHykjyvPFtoSaml+kBH+eeKq74uNbooKC4FRv35Hx6KQ+zh79z5NfXJ
	 UcM+YLuQ+o/qg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EF539408B3;
	Mon,  7 Dec 2026 18:15:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 17A7325C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:14:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EA159605DE
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:14:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 47LZllmqbeli for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 18:14:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EFB2F605D2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::332; helo=mail-ot1-x332.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=lBBiDgRp
Received: from mail-ot1-x332.google.com (mail-ot1-x332.google.com
 [IPv6:2607:f8b0:4864:20::332])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EFB2F605D2
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:14:50 +0000 (UTC)
Received: by mail-ot1-x332.google.com with SMTP id
 46e09a7af769-8470d7d430fso1823626a34.3
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 10:14:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796667289; x=1797272089;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WsZQRK5A8CSbLLzfdi2iuoD/tNblXFadOwlUGotoXdk=;
 b=lBBiDgRp8MWOiVDOMekVA55xuwWmtmP2l7A9l8cFIbP3BB9zHLzF2wToCQV9SlnVdX
 u9XcE75PRFr3SumDPs6VuR3xjZllglCLco0oVrpanCHb++FMCnhL5Iu6WEWOtUxxRxSl
 eD6jOog/Eyujr+V46Lm924hNZSmbeZPei2QVXJT3K00JBJm9rbTmnUHH+fuDCNHRKH8T
 vEbRqztrdorKZSMpzTx+ARYOdTJwBSbV1U9Zh/StRtranPy285UIQWZe6dCPcyU7XxfH
 yLbTO1Ld4+bIA0HpISdb5Ag/ZRcl62o1V9HY7XsHLsfQ1LzYshMWIVvwZnnSo5+C9GSP
 QJEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796667289; x=1797272089;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WsZQRK5A8CSbLLzfdi2iuoD/tNblXFadOwlUGotoXdk=;
 b=DFDTMQrYQV5/5A8Dtf8y3i7czJIeU1hxEfBzxIioUJj51QvM5CoyvAIwJ9XeZntbuM
 UGdesuhM0zFPambyQNJYcqoR9G43ek00veUHy25Ys+1FpMghseQRtnEgs/BifzsMfiVd
 oiOzR7FOddjZ1Zc9fmlQE9WhGepgVRpyKv8YZGCBLzyoKAvyx3CpEwnML4mzReo+hPJZ
 4q6roDH9kIiU6VRp5CYgPftV6cQvb22PUzX5TIbY83ICIg3QqGDeYsy8s4PW0otBW3gP
 fPAHwjNQKQrIexu6QeKIs8zx4se+sa9Ib7vGWPzMIooE6N933hnemNtNHK23lrPWB64K
 yW1Q==
X-Gm-Message-State: APuU4Z9fbfhJaoWBgqGpIY6EZGtlZAsOOOlm++yeZelFuQY4KfzH9cxC
 vRpHcg1TpYE8aQDz7fa0YEwXHt9olNcpdWg9/fBGwYa4yO/Y4kkts1wO
X-Gm-Gg: AZFdTZezs5mHcQIPuSsOIOmfpzQNO5RiZ2EWkUzKzrf6JKJzlwF9Am0cr6iVtBK1rJ8
 fNULfQVU9371qgV0QmlZ79TFJI7G48IKfBm7ZaLoMtwJZIsUybOPaL4vxOE40FmCNK4EPx94lSH
 waxmm1kwv1fgTJmqLvRL4Yjviazx45VgpJDw0DTVNxH8HBwq5D7Fk7EFGUnXyb1Ea1a/jbFnzsX
 NJIcgKJPENwCxNnKqW+WXbqDIBrr66ZC8SJY61Zv7Pm/Pxm2vfequLWBRg1HdgI2fhN3N41kx9a
 6URN1HiUw+fM+LOyUogDKwOQb2grphsTobal8LMtC5V/x07i8fFf1v0uw2hNOoZcLv9Vf02cVbC
 3Kh8IUehG660KgeqhNiiVnf8/eUl8bsj8xqFb3WrSmUs8TQbR11e+kUCVoiIcWLl0vy7TeJ9g9w
 QdIyMx5DILxGLWBBLN2KhF+8bKoDyisDNBzQGBpjA0vLTGP1OdXx5bbai/WA2I9yn8oAePSWIJp
 IDfZ4lCHqH570M3+86GRrpn9CV9gDVqA5hBxn5v0q2+0tZC+ZcR5pRaAhjRWcfC8MBAtLu3Nt7m
 3jKy2HqDlObX6RgkDQCpKny2yeQhLmkRd9YtLPFmPsNNeK7JWGL0YHzy+z652WqXSdXGBxX2a5D
 ta1o7d4YpXRn1mpWIx6nst4rYLnuQ8KWmip+wCWYCuuKhZ+VsRPbUxubJOtMsB2AeaDbVkl00oh
 tI/k9eI8KNxS3gWLSrH+ZF24qWkNrW5GcFoNHQ4Nq+69E7+Qb7tIjxuy0=
X-Received: by 2002:a05:6830:2e12:b0:818:56c:a8f6 with SMTP id
 46e09a7af769-863f8a18b64mr10729969a34.26.1796667289479; 
 Mon, 07 Dec 2026 10:14:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f815f267sm11798774a34.2.2026.12.07.10.14.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 10:14:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 11:14:15 -0700
Subject: [PATCH v4 09/11] net: lwip: add UDP Fastboot server
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-submit-lwip-fastboot-v1-v4-9-32df5fe57584@gmail.com>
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

Add the lwIP UDP transport for the shared Fastboot protocol engine.
Use the lwIP UDP API on lwIP builds. The legacy transport already
sends and receives UDP through the core network loop. Configure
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
 drivers/fastboot/Kconfig   |   3 +-
 include/net/fastboot_udp.h |   7 +++
 net/Makefile               |   3 +-
 net/lwip/Makefile          |   1 +
 net/lwip/fastboot-lwip.h   |  21 ++++++++
 net/lwip/fastboot_udp.c    | 120 +++++++++++++++++++++++++++++++++++++++++++++
 8 files changed, 160 insertions(+), 5 deletions(-)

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
index b56cd4fafb3..4a9d37afc78 100644
--- a/drivers/fastboot/Kconfig
+++ b/drivers/fastboot/Kconfig
@@ -28,7 +28,8 @@ config USB_FUNCTION_FASTBOOT
 	  This enables the USB part of the fastboot gadget.
 
 config UDP_FUNCTION_FASTBOOT
-	depends on NET_LEGACY
+	depends on NET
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

