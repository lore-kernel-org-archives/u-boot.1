Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE80606A323
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 06:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VjdHnffN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S44nTAwP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3CB956064E;
	Sun, 29 Nov 2026 06:55:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yPLwJKj16LDk; Sun, 29 Nov 2026 06:55:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EA27460670
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795935310;
	b=dQc706QW4A9DOzcrIfk3vKq5KNPzzM5r5twjiBk2XJ5HDO8lJFwqi2xyuSr+5hcywTZn
	 A7bzSI74BWK8UAd0usMsMEC1o9vuwlegmgB0fuTU49Rbte8yZkmUIKN0oLPDKBGL2/7QP
	 gYqld6WLBMq/nwYHEaDl03rFIAi3MfIVwDhXFH4Nk48XnUxFueA7jfvs99FuIioG6A8cb
	 x29nQv7dvuTyBbdmPXTtgw5Lf4cMeRkYfyhqVF9HduAMq6Oxl64XgPXqlJFWhgZj70VO3
	 L9hITk0Xx/OJnmgVoCvtHNJ9aP9ZEqNHLjE6TvNdniTsCVx6KAX6qFg0uGAoY79B+VA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795935310;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=HycxgegxNjShzaarWv0S8H9nqO9qc1k3ofj0w199sNA=;
	b=ItCDyDkbAHwK5v+9nskfR1p0hkq6LDYRz/QilXrDcf137wPPVL2aCBpH/iQR1DQVjbyX
	 8JoVogzRduI8GDsuHMakkSf4GOBQdwQJJRmideQ6sWMmmdWjBgbgLzhwEvxcQiCEw4r4W
	 gJppjcHmNKQT8w02HechlVDBaUb9kwLEpVxbKrLlyDtM+vh+LK57HveWPt1JDjehuO1Z/
	 jCc4bH6v35occltrlhKzZLxkoXFmk7hIHV2yKlDg7JTZO9rcpm8NCGTn8OzvsjtIjq1gx
	 krTLYjQH3TY0EtiCGwWSUw+TXFTbm2dL7q1H2UikvpfA0ukGUHquFOsamH5+KfG0nzw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S44nTAwP;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795935310;
	bh=HycxgegxNjShzaarWv0S8H9nqO9qc1k3ofj0w199sNA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VjdHnffNcu0XSir0kQBxsq/SkI4zbnWa4NvOauDmpCbpzd+3KJfnpKztbLjd/iXTg
	 K8wsgcgN+d5k+M9NotU/hefy9O7LYL8+ACJpOfy41RBaTxzv1NAiT7bzVKT8HvdgSI
	 YDdurpLjJZDb4rbIj+HHtwk3VixjKVPXxCgTxmhNUSLjHWynFE3eDFgDOnr4WaLeQf
	 VOBnjlOlASw0p7Ggh7HqjLvgFUrk1PZTKi+tosmuXGASMdI1EbYVlFkQ/aPbtLC/6p
	 tlTKwyfH0RM0tH0r4lCuoampHe/VdkCLM5SNFZEJObAlM3VwYk7QQuv7+JnVE8+xYy
	 BGJS4fyvfWklw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EA27460670;
	Sun, 29 Nov 2026 06:55:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3EA133C0
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:55:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2458E6061B
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:55:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P234t79TtYOP for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 06:54:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D6B3C60615
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::334; helo=mail-ot1-x334.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=S44nTAwP
Received: from mail-ot1-x334.google.com (mail-ot1-x334.google.com
 [IPv6:2607:f8b0:4864:20::334])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D6B3C60615
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:54:57 +0000 (UTC)
Received: by mail-ot1-x334.google.com with SMTP id
 46e09a7af769-843b6f8e2c7so8834693a34.1
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:54:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795935297; x=1796540097;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HycxgegxNjShzaarWv0S8H9nqO9qc1k3ofj0w199sNA=;
 b=S44nTAwPrf4G8oai5Z1UIEp7vkCCUK3+Vk5RJYjkW+SMtkil+CaJ3vXQCzo2Ta9oqz
 PWSBvPHHeP2hG/gGOU+diXlSjYynfPrCO0ZaAaTbx/msu7ZboSoOFuav9M7UFxei+2k5
 ZvGd7LgUN1Gv5y7Lx5KfVT9vRzQGoXVluzqGnEZcv3QcmGmrESbOExdZguY1lcRcWUzU
 Pac8ZBdL6HoIox/Njv1dR1zpecJgmdCeHnr+uLxXb8K3hhpGgw7KdZSkhrNKhNDh0Cz/
 FZiO+2J46tNOoyp0KfpWKzM1gEpHzB/scvsU+jOxLaHQN9uyB5jLiw8HXvlVRtU1q48b
 uAtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795935297; x=1796540097;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HycxgegxNjShzaarWv0S8H9nqO9qc1k3ofj0w199sNA=;
 b=sWg5LdEyYgeUgs0HvCkkHSamHVT1Q9f3WtUTREoEJ/Q6tKA91NZFK5B3qh5UIi2fk5
 kNg5oxVmLUvF0vU7Azp/Fk08BUpqhQCkiEUInZjJwt3AyUQliypZ4fGYTChlvkz0YSZC
 mG9Prap66xyIMoAGnkIGNN9lwR5uh/AYLcQC5pJOA5VsUdtwN+U14pH14o5OXU1X7RVu
 xaFA5jorqoM1/N/7PwuBrkx7TjF2FKVjE7Xd7zji0yV/FPpKIQz+OaT0fRPUFdIBM5TO
 Y80+YnKC5G7mh3FY/zqerIoFMfG6UsoLXFBPxyevZBNejrRSS02/rx5+BvVKByEKvTyz
 4FoA==
X-Gm-Message-State: APuU4Z8b4+7AqlSJFY9Lk6RNkmnp0q6lgGW4RFiBFAd4E/r1f415kLo3
 jzeYIxyH0XFFJVKV6CG0KRbBb+LcT5SJ1xtcXtM025bkSw6xXzGoOsMr
X-Gm-Gg: AZFdTZe8rfoXRPt7TT7rZVTKnkyZAKpDrc5oN5aw7hRRx+LJc7yl1uOu4aRXeq3Tvls
 U+0pZTe7ozrN6FH/uSkSfY/Et+hjMZtTWaM+wAhqBJiMpp6WHuY+eNFVJLvtsCTGwvmzW+4o4+T
 AG1eRpY66VweSR/OHrTjtu97BUd1mUSB1EN9n6jWxpvTODk5qmVBEBfXdx3e8JGiTOc7xZ873GY
 qLikUD7gMRWGSXdPwEKTL4RHNiZdsXVR2OGoDdlyl/zsb8kX0YXGwLQd5dE1mD+3DDws1+TEEG/
 Cd2hc5FtWDABIKkCxLH9WKmifh2xI3xWPNb0LNQDhA/GAnzDSxWW8b00coCss3Ybf0cvmtfZk82
 T8U0DSmwCpsezXN55VcwpQWI46IIeVv/dQKviohJcbnLUCc/ysepTuSxvqGP+pYdh4b+TGYRkUU
 r2Kf8PMYDdJxhmQwkN5ZTNw0TJ5rLyfqKT1Jz53sMUWyX+eQRerx3lVdZE6X9O55HoIpSFyBy2g
 AMGaJLzpka0xj9GUDm4kpWNvZkVzJkb4per90g4+NR9Zz9sdIhFIq3OJgCh2pq22j//Nrhbi5Hy
 vwbI4a3lcXxc8i8XSuj+ojqakEUhiiM9FTUrGYkFrCbsfZHLz3pZlS44QnGBaosALcFOmWRHa9E
 xUT++aUFiusa3iRT8nS+NWBmjk8Khi9RNQeFxwkBE7T3WJIDVh7aukCvAKv6KgzIfQ6lyzIruij
 3s+6EN4btYsGFzxIQBMPYF/ZXI5q9TaPE1osTaYZiEKK+/zWdWtHjPlZM=
X-Received: by 2002:a05:6808:4f06:b0:53a:9d3c:caad with SMTP id
 5614622812f47-57a0a4079a5mr32524682b6e.25.1795935296958; 
 Sat, 28 Nov 2026 22:54:56 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57a3485a164sm21001063b6e.10.2026.11.28.22.54.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 22:54:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 28 Nov 2026 23:54:41 -0700
Subject: [PATCH v2 10/11] net: lwip: add TCP Fastboot server
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-submit-lwip-fastboot-v1-v2-10-2cac7858b38f@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 MAINTAINERS                |   1 +
 cmd/fastboot.c             |  12 +-
 drivers/fastboot/Kconfig   |   4 +-
 include/net/fastboot_tcp.h |  12 +-
 net/fastboot_tcp.c         |   2 -
 net/lwip/Makefile          |   1 +
 net/lwip/fastboot_tcp.c    | 312 +++++++++++++++++++++++++++++++++++++++++++++
 7 files changed, 333 insertions(+), 11 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 13b4bcdad89..b06ce122ce2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1052,6 +1052,7 @@ F:	net/fastboot-udp-common.c
 F:	net/fastboot_tcp.c
 F:	net/fastboot_udp.c
 F:	net/lwip/fastboot-lwip.h
+F:	net/lwip/fastboot_tcp.c
 F:	net/lwip/fastboot_udp.c
 F:	test/dm/fastboot.c
 F:	test/dm/fastboot_udp.c
diff --git a/cmd/fastboot.c b/cmd/fastboot.c
index 6502c899c1d..08b151445fc 100644
--- a/cmd/fastboot.c
+++ b/cmd/fastboot.c
@@ -9,6 +9,7 @@
 #include <command.h>
 #include <fastboot.h>
 #include <net.h>
+#include <net/fastboot_tcp.h>
 #include <net/fastboot_udp.h>
 #include <vsprintf.h>
 #include <linux/printk.h>
@@ -36,7 +37,6 @@ static int do_fastboot_udp(int argc, char *const argv[],
 	return CMD_RET_SUCCESS;
 }
 
-#if CONFIG_IS_ENABLED(NET_LEGACY)
 static int do_fastboot_tcp(int argc, char *const argv[],
 			   uintptr_t buf_addr, size_t buf_size)
 {
@@ -48,7 +48,8 @@ static int do_fastboot_tcp(int argc, char *const argv[],
 	}
 
 	fastboot_init((void *)buf_addr, buf_size);
-	err = net_loop(FASTBOOT_TCP);
+	err = CONFIG_IS_ENABLED(NET_LEGACY, (net_loop(FASTBOOT_TCP)),
+			       (fastboot_tcp_run()));
 
 	if (err < 0) {
 		printf("fastboot tcp error: %d\n", err);
@@ -57,7 +58,6 @@ static int do_fastboot_tcp(int argc, char *const argv[],
 
 	return CMD_RET_SUCCESS;
 }
-#endif
 
 static int do_fastboot_usb(int argc, char *const argv[],
 			   uintptr_t buf_addr, size_t buf_size)
@@ -130,10 +130,8 @@ NXTARG:
 
 	if (!strcmp(argv[1], "udp"))
 		return do_fastboot_udp(argc, argv, buf_addr, buf_size);
-#if CONFIG_IS_ENABLED(NET_LEGACY)
 	if (!strcmp(argv[1], "tcp"))
 		return do_fastboot_tcp(argc, argv, buf_addr, buf_size);
-#endif
 	if (!strcmp(argv[1], "usb")) {
 		argv++;
 		argc--;
@@ -144,8 +142,8 @@ NXTARG:
 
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
index 5160342e5d2..5dd138fa756 100644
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
index b9b4f707b14..05ad3f9a1af 100644
--- a/net/fastboot_tcp.c
+++ b/net/fastboot_tcp.c
@@ -8,8 +8,6 @@
 #include <net/fastboot_tcp.h>
 #include <net/tcp.h>
 
-#define FASTBOOT_TCP_PORT	5554
-
 static const unsigned short handshake_length = 4;
 static const uchar *handshake = "FB01";
 
diff --git a/net/lwip/Makefile b/net/lwip/Makefile
index c6e76fff78d..bf4bb23eea5 100644
--- a/net/lwip/Makefile
+++ b/net/lwip/Makefile
@@ -12,6 +12,7 @@ obj-$(CONFIG_CMD_TFTPBOOT) += tftp.o
 obj-$(CONFIG_WGET) += wget.o
 obj-$(CONFIG_CMD_WOL) += wol.o
 obj-$(CONFIG_$(PHASE_)UDP_FUNCTION_FASTBOOT) += fastboot_udp.o
+obj-$(CONFIG_$(PHASE_)TCP_FUNCTION_FASTBOOT) += fastboot_tcp.o
 
 ifeq (y,$(CONFIG_WGET_BUILTIN_CACERT))
 $(obj)/builtin_cacert.c: $(CONFIG_WGET_BUILTIN_CACERT_PATH:"%"=%) FORCE
diff --git a/net/lwip/fastboot_tcp.c b/net/lwip/fastboot_tcp.c
new file mode 100644
index 00000000000..acd3f97464a
--- /dev/null
+++ b/net/lwip/fastboot_tcp.c
@@ -0,0 +1,312 @@
+// SPDX-License-Identifier: BSD-2-Clause
+
+#include <console.h>
+#include <fastboot.h>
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
+		fastboot_data_reset();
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

