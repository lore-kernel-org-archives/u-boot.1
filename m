Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DF0C606A324
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 06:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fsgDuG6f;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A6GthjF7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id ED30460635;
	Sun, 29 Nov 2026 06:55:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vgxOyXQc_VaA; Sun, 29 Nov 2026 06:55:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4939B60619
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795935302;
	b=lrW05JMycgxa9OClw/kP64sS9vsznaHBWRdRXk+UN57NYoK+33XaAp5/cG98KF8uJWUR
	 TDSLH/0zOrbGwWI3QJltRL9aKnMbQXiApSWm2eHniapruOpTgDgEShh31bNn+IgMwmP1L
	 OlrKuk3HeNtGp9KnWyB3JnTsclpIIrjV7FLVjpc23RvNxcOw5oAoIp6Op9tzB+QrB1VHL
	 GtnrhD2kj3orT6AnSjRdO1MDUc/ZIxX1omLjWlFYgr8Nw76HahrCsnXP7ce9WGxe5KBUD
	 xlzAkE55BwUZph2NqhnbS1ZRDKQ4wEeErRmivSfP/VSzCaBqpk0mhJRv8pAei96diSQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795935302;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=LWwPHlH9hyhbngJ6vq9xzq/mTCknNN3KHxOxKbHJju0=;
	b=Je945oLPbxsvZeGq2qbjySu3H0B+0FXvOtsPJgrEYK+GA4NnMav2YdCGb2UiR3zXU6xD
	 AXQwuckZaAuYIU0jfuIofvamz5nfpCsGEUfY6GSR2RyIWG6YaH/bICV/i/pgo+bpl6Gge
	 c7f7I30Fk9qMNd0sOZ13jedRqRjbxS/eJMMJwusqtyHedvpyjuwWqqQOs/8eY5A8MLmkg
	 /NEtMo3snUJ3ORBEbDtu1vIyGK6BkIN+3sqxhkO2FRo027Dj+CkFc9ON2bJlIqxzLhH1A
	 kILZO1jkARziGV1AiU/CLR5qY/UbsfgjOgI5AZWbGN0tTSjlFM0ibLd3Pp+sm779u0A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A6GthjF7;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795935302;
	bh=LWwPHlH9hyhbngJ6vq9xzq/mTCknNN3KHxOxKbHJju0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fsgDuG6fVaIaUHjv+9ND88oYYyKLBAKnrxzGs3+2f4uDwv+ywIpqLu9wagtakrYNP
	 goIm2OyHakVNrWBaypc5HuYbJonDpJhRaBQ4OyNJagOPYPUvoWj+F4+53gD8MniW+4
	 KEr3aTmrFrs3sre74Do7icJHx/QbJvo1FOUGXqlOx67eYUC4GW0RjEt6hC3l0ICSzp
	 yAfzZ4tkvhehTMFhzu9rEgrj2XDsnFu/pVkj4+6UTp4WVyts83Ac+FrwQopmP7g6U0
	 ngQk7C24xNgviOS9J5fDU9Muwi6+6BQDuM/jFSutuWGzoCLZi+VxNXakG0lh044Xx2
	 ehyyEMoz9fL3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4939B60619;
	Sun, 29 Nov 2026 06:55:02 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 154CAA11
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:54:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EDE0060640
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:54:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BlHSvgGLMysa for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 06:54:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2C76F60616
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22a; helo=mail-oi1-x22a.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=A6GthjF7
Received: from mail-oi1-x22a.google.com (mail-oi1-x22a.google.com
 [IPv6:2607:f8b0:4864:20::22a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2C76F60616
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:54:51 +0000 (UTC)
Received: by mail-oi1-x22a.google.com with SMTP id
 5614622812f47-4b28d7c729fso7195622b6e.0
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:54:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795935291; x=1796540091;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LWwPHlH9hyhbngJ6vq9xzq/mTCknNN3KHxOxKbHJju0=;
 b=A6GthjF7kw9VZ7QAd2nW7VWRaWgc3u2Jupx5kCNE98w+PnwK/qQQJM0A944efYlT01
 PQQmk6fmcZkcCHAueCRaCKYmH+wY+SDEJuT1gvqdN3gs5+OtCqtUg+uh/ziQSHoBWO8p
 cxiGEvNgrN/2nhO8Gd/SKr6zgd7IXEVr/7s9KnLLelSxX5+zTtA1oeQ6D8T/nNSfqVMZ
 vMf7pzHXbEfE7aogQ3KsywR7RrkgiMW7LCrh841Yd2duo/s7s7WWcwy9QESNFDfIiNpP
 LrMTXJ3spXX9ANZO8NOKz9Hj6RNtoAgva5+h5QViZ3aX2KAQWt0Np+YZCpcmRSBrlS1R
 SCdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795935291; x=1796540091;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LWwPHlH9hyhbngJ6vq9xzq/mTCknNN3KHxOxKbHJju0=;
 b=aV+xDIHOTi4X328a7jT/CYzudCzduBzkRuySE9GeVUa1Hs3bwkK11VGe9aChTeNQXQ
 lSOo1DGF7HhWu/cfYx6JLkgPgPEKnFWcxuBsq/98FBvsep0ApCS3dIKvJLlmAQNH/j8i
 kmFiRAuLs5gV/efq+rkMqWaGeKjJduSqlmMZg95NG6SaGf31b0pvb+LV/OJLp4X+BG8j
 LQreBPcrKN0qENMXl1omuUoarPnyWwjdoBxaW4YzhPzji8VT7gYeY2cYEKiSn2GJc/6u
 pTnczJVIoxYnIBUtF3up/5HeVJTwaqtmqBARjMhimDfFCvCKdg7N1LQ26jTfZd/DM5yv
 7adQ==
X-Gm-Message-State: APuU4Z/vbN1qbDb31scNkeHC7IDMbc7DHl2hiKiGl5EzI4Gjc6XrPVr1
 YAx8azi4ksWfoeFAZsLz6cUPWmYivjljAgyebfO2y+DguTyMNSQEeRrn
X-Gm-Gg: AZFdTZfaizBjk+F6wg+yqxL+iygzm4Sp+0mYIrOnbrSwfJTXfKUwCm8gHsG/g+IDQU0
 aGtoLuL955NnKq8oq6X8pLZyW4tB3zRA56TL/PdvCUscAJiayAaaGi7HfUNeLqMH/xpV9xDh4Wb
 XKaLEUHciV/AEU03AHFG7nqb7aaoKsOysxx2lurGEpP/Z/gSqlk9i603p9b2ZuB7HEaYJ7tfi2i
 p8sgjvCu9DmalvbJQpVtjit2GQjPqX6KDOzg5whuxGQ8eM0c+kqInAF6gBqIa2SV4CfUl3SA9hr
 5VfY2U8eWbkA+91KmjHOygxlbCJKAE0BY0On7QHYZAEVvb+bpXHyy404mz2S+lQGB+CUApKU6sR
 skzMFStoPvOMBf0CkJjoey8wnneZGvVCAeTr4cyxcLAITgKQpemjmxKfbiEjS9LhD7PwWSGrSZs
 PCTpJCSwVUaIcPmMTvKh5ZvYOUlmnNhQJ9mMy8MFiD+lp2WxTNzpH0qR7d0AEeUwH4fu9S5sJne
 2HF6ERRP0B1xGZFjDhPCFfmfSv22stZ+J0Y1mIEyX3RC+Vd5cxWxvmIxvpwjBMJu6QHFg9hZJ6F
 spZOpdaifpanfr76co0P4rN/Pn1OvU8YiB2fJRy2bOghzClkVtbLvZitnuI4U6hX+JS+U3/kfOZ
 fpo7UUl4XA5tuQ4NKkLH2TUJ/lu0hVWt+SlN9g5aZYIgQVVEznYUuSG5c1e6iuJFpfwmVNui0hp
 W22twetCMzhxS2h5CZ3rGSSfZGZE6tgaYoVO0pbP5d1fknIbjywIpOmDE=
X-Received: by 2002:a05:6808:2391:b0:4d6:9153:2966 with SMTP id
 5614622812f47-57a0a5191c1mr29017421b6e.55.1795935290736; 
 Sat, 28 Nov 2026 22:54:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57a3485a164sm21001063b6e.10.2026.11.28.22.54.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 22:54:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 28 Nov 2026 23:54:37 -0700
Subject: [PATCH v2 06/11] net: fastboot: reply once per sequenced UDP request
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-submit-lwip-fastboot-v1-v2-6-2cac7858b38f@gmail.com>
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

A Fastboot host waits for one reply to each request. Sending every INFO
for getvar:all in response to one read advances the server sequence
past the host. Losing a reply can then skip an entry or repeat a command.

Retain each sequenced reply for retransmission and advance the command
only on the next host read. Answer Query and unknown packet IDs without
changing the active session's sequence or cached reply.

Run commands outside the receive handler and answer progress reads
through the existing callback. If a new Init arrives during a synchronous
command, retire the old session and reserve the sequence for the host's
retry. The old command can finish without sending its result to the next
client. Pass a boot action to the transport only after it accepts the
final OKAY.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 include/fastboot.h         |  21 ++
 include/net/fastboot_udp.h |  35 +++-
 net/fastboot-udp-common.c  | 495 ++++++++++++++++++++++++---------------------
 net/fastboot_udp.c         |  51 +++--
 net/net.c                  |   3 +
 5 files changed, 352 insertions(+), 253 deletions(-)

diff --git a/include/fastboot.h b/include/fastboot.h
index ab1dd785bf3..86e00039cf9 100644
--- a/include/fastboot.h
+++ b/include/fastboot.h
@@ -170,6 +170,27 @@ void fastboot_boot(void);
  */
 void fastboot_handle_boot(int command, bool success);
 
+/**
+ * fastboot_is_boot_command() - Check whether a command ends the Fastboot session
+ *
+ * @command: Command ID returned by fastboot_handle_command()
+ * Return: true if successful completion boots, continues, or reboots the device
+ */
+static inline bool fastboot_is_boot_command(int command)
+{
+	switch (command) {
+	case FASTBOOT_COMMAND_BOOT:
+	case FASTBOOT_COMMAND_CONTINUE:
+	case FASTBOOT_COMMAND_REBOOT:
+	case FASTBOOT_COMMAND_REBOOT_BOOTLOADER:
+	case FASTBOOT_COMMAND_REBOOT_FASTBOOTD:
+	case FASTBOOT_COMMAND_REBOOT_RECOVERY:
+		return true;
+	default:
+		return false;
+	}
+}
+
 /**
  * fastboot_handle_command() - Handle fastboot command
  *
diff --git a/include/net/fastboot_udp.h b/include/net/fastboot_udp.h
index d08ad6cdc81..5a0a0f9c58a 100644
--- a/include/net/fastboot_udp.h
+++ b/include/net/fastboot_udp.h
@@ -9,31 +9,46 @@
 #include <stdbool.h>
 #include <linux/types.h>
 
+#define FASTBOOT_UDP_PACKET_SIZE	1024
+#define FASTBOOT_UDP_HEADER_SIZE	4
+
+typedef bool (*fastboot_udp_output_fn)(void *peer, const u8 *packet, unsigned int len);
+
 /**
- * Wait for incoming UDP fastboot comands.
+ * Wait for incoming UDP Fastboot commands.
  */
 void fastboot_udp_start_server(void);
 
 /**
- * fastboot_udp_output() - Send a complete Fastboot UDP packet
- *
- * @packet: Packet bytes, including the UDP Fastboot header
- * @len: Packet length
- * Return: true if the packet was accepted by the transport
+ * fastboot_udp_init() - Start a UDP server
+ * @peer: Transport-owned address of the active client, valid until server exit
+ * @output: Send a packet to the supplied address; return true on acceptance
+ * @poll: Process incoming packets between storage operations, or NULL
  */
-bool fastboot_udp_output(const u8 *packet, unsigned int len);
+void fastboot_udp_init(void *peer, fastboot_udp_output_fn output, void (*poll)(void));
 
 /**
  * fastboot_udp_input() - Process a received Fastboot UDP packet
  *
  * @packet: Packet bytes, including the UDP Fastboot header
  * @len: Packet length
+ * @sender: Transport address of this packet's sender
+ * @same_peer: Sender has the active client's address and UDP port
+ * Return: true if a new Init was accepted. The transport must then copy
+ * the sender into the active client address supplied to fastboot_udp_init().
+ */
+bool fastboot_udp_input(const u8 *packet, unsigned int len, void *sender, bool same_peer);
+
+/**
+ * fastboot_udp_run_pending() - Run a Fastboot command staged by input
+ *
+ * Return: Boot action once its final OKAY is accepted, or -1
  */
-void fastboot_udp_input(uchar *packet, unsigned int len);
+int fastboot_udp_run_pending(void);
 
 /**
- * fastboot_udp_init() - Initialize Fastboot UDP protocol state
+ * fastboot_udp_poll() - Run any command staged by the legacy UDP handler
  */
-void fastboot_udp_init(void);
+void fastboot_udp_poll(void);
 
 #endif /* __NET_FASTBOOT_H__ */
diff --git a/net/fastboot-udp-common.c b/net/fastboot-udp-common.c
index 69a35b5f33c..5fbf2e1ddf1 100644
--- a/net/fastboot-udp-common.c
+++ b/net/fastboot-udp-common.c
@@ -3,12 +3,14 @@
  * Copyright (C) 2016 The Android Open Source Project
  */
 
-#include <command.h>
 #include <fastboot.h>
-#include <net.h>
+#include <asm/byteorder.h>
 #include <asm/unaligned.h>
 #include <net/fastboot_udp.h>
+#include <linux/build_bug.h>
+#include <linux/kernel.h>
 #include <linux/printk.h>
+#include <linux/string.h>
 
 enum {
 	FASTBOOT_ERROR = 0,
@@ -18,275 +20,310 @@ enum {
 };
 
 struct __packed fastboot_header {
-	uchar id;
-	uchar flags;
-	unsigned short seq;
+	u8 id;
+	u8 flags;
+	__be16 seq;
 };
 
-#define PACKET_SIZE 1024
-#define DATA_SIZE (PACKET_SIZE - sizeof(struct fastboot_header))
+#define FASTBOOT_UDP_MIN_PACKET_SIZE	512
+#define FASTBOOT_UDP_CONTINUATION	BIT(0)
 
-/* Sequence number sent for every packet */
-static unsigned short sequence_number = 1;
-static unsigned short packet_size;
-static const unsigned short udp_version = 1;
+static enum {
+	UDP_COMMAND,	/* collecting command fragments */
+	UDP_READY,	/* complete command, waiting for a host read */
+	UDP_QUEUED,	/* read received, run outside the receive callback */
+	UDP_RUNNING,
+	UDP_DISCARD,	/* acknowledge the rest of a failed host write */
+	UDP_RESULT,	/* response pending for the next host read */
+	UDP_DOWNLOAD,
+	UDP_MORE,
+} state;
+
+static void *session_peer;
+static fastboot_udp_output_fn send_packet;
+static void (*poll_rx)(void);
+static u16 sequence_number, max_packet_size;
 static bool initialized;
-static char command[FASTBOOT_COMMAND_LEN];
-static int cmd = -1;
-static bool pending_command;
 
-static uchar tx_packet[PACKET_SIZE];
+struct fastboot_packet {
+	struct fastboot_header header;
+	char data[FASTBOOT_RESPONSE_LEN];
+};
 
-/* Keep track of last packet for resubmission */
-static uchar last_packet[PACKET_SIZE];
+static struct fastboot_packet last_packet;
+static_assert(sizeof(last_packet) <= FASTBOOT_UDP_MIN_PACKET_SIZE);
 static unsigned int last_packet_len;
+static int cached_action, boot_action;
 
-/**
- * fastboot_udp_send_response() - Send an response into UDP
- *
- * @response: Response to send
- */
-static void fastboot_udp_send_response(const char *response)
+static struct fastboot_header command_read;
+static char command[FASTBOOT_COMMAND_LEN], result[FASTBOOT_RESPONSE_LEN];
+static unsigned int command_len;
+static int command_id;
+static bool read_answered;
+static const char *progress_message;
+
+static void send_uncached(const struct fastboot_header *header, const void *data,
+			  unsigned int len, void *peer)
 {
-	uchar *packet;
-	uchar *packet_base;
-	int len = 0;
-
-	struct fastboot_header response_header = {
-		.id = FASTBOOT_FASTBOOT,
-		.flags = 0,
-		.seq = htons(sequence_number)
-	};
-	++sequence_number;
-	packet = tx_packet;
-	packet_base = packet;
-
-	/* Write headers */
-	memcpy(packet, &response_header, sizeof(response_header));
-	packet += sizeof(response_header);
-	/* Write response */
-	memcpy(packet, response, strlen(response));
-	packet += strlen(response);
-
-	len = packet - packet_base;
-
-	last_packet_len = len;
-	memcpy(last_packet, packet_base, len);
-	fastboot_udp_output(packet_base, len);
+	struct fastboot_packet packet;
+
+	packet.header = *header;
+	memcpy(packet.data, data, len);
+	send_packet(peer, (const u8 *)&packet, sizeof(*header) + len);
 }
 
-/**
- * fastboot_timed_send_info() - Send INFO packet every 30 seconds
- *
- * @msg: String describing the reason for waiting
- *
- * Send an INFO packet during long commands based on timer. An INFO packet
- * is sent if the time is 30 seconds after start. Else, noop.
- */
-static void fastboot_timed_send_info(const char *msg)
+static void send_cached(void *peer)
 {
-	static ulong start;
-	char response[FASTBOOT_RESPONSE_LEN] = {0};
-
-	/* Initialize timer */
-	if (start == 0)
-		start = get_timer(0);
-	ulong time = get_timer(start);
-	/* Send INFO packet to host every 30 seconds */
-	if (time >= 30000) {
-		start = get_timer(0);
-		fastboot_response("INFO", response, "%s", msg);
-		fastboot_udp_send_response(response);
+	if (send_packet(peer, (const u8 *)&last_packet, last_packet_len) && cached_action >= 0) {
+		boot_action = cached_action;
+		cached_action = -1;
 	}
 }
 
-/**
- * fastboot_send() - Sends a packet in response to received fastboot packet
- *
- * @header: Header for response packet
- * @fastboot_data: Pointer to received fastboot data
- * @fastboot_data_len: Length of received fastboot data
- * @retransmit: Nonzero if sending last sent packet
- */
-static void fastboot_send(struct fastboot_header header, char *fastboot_data,
-			  unsigned int fastboot_data_len, uchar retransmit)
+static void cache_reply(const struct fastboot_header *header, unsigned int len,
+			int action, void *peer)
+{
+	last_packet.header = *header;
+	last_packet.header.flags = 0;
+	last_packet_len = sizeof(*header) + len;
+	cached_action = action;
+	sequence_number++;
+	send_cached(peer);
+}
+
+static void reply(const struct fastboot_header *header, const char *response,
+		  int action, void *peer)
+{
+	strlcpy(last_packet.data, response, sizeof(last_packet.data));
+	cache_reply(header, strlen(last_packet.data), action, peer);
+}
+
+static void send_result(const struct fastboot_header *header, void *peer)
+{
+	int action = -1;
+
+	if (!strncmp(result, "DATA", 4) && command_id == FASTBOOT_COMMAND_DOWNLOAD) {
+		state = UDP_DOWNLOAD;
+	} else if (!strncmp(result, "INFO", 4)) {
+		state = UDP_MORE;
+	} else {
+		state = UDP_COMMAND;
+		if (!strncmp(result, "OKAY", 4) && fastboot_is_boot_command(command_id))
+			action = command_id;
+	}
+	reply(header, result, action, peer);
+}
+
+static void ack_failed_write(const struct fastboot_header *header, void *peer)
 {
-	uchar *packet;
-	uchar *packet_base;
-	int len = 0;
-	const char *error_msg = "An error occurred.";
-	short tmp;
-	struct fastboot_header response_header = header;
-	char response[FASTBOOT_RESPONSE_LEN] = {0};
-
-	/*
-	 * We will always be sending some sort of packet, so
-	 * cobble together the packet headers now.
-	 */
-	packet = tx_packet;
-	packet_base = packet;
-
-	/* Resend last packet */
-	if (retransmit) {
-		fastboot_udp_output(last_packet, last_packet_len);
+	state = header->flags & FASTBOOT_UDP_CONTINUATION ? UDP_DISCARD : UDP_RESULT;
+	reply(header, "", -1, peer);
+}
+
+static void fail_write(const struct fastboot_header *header, const char *reason,
+		       void *peer)
+{
+	command_id = -1;
+	fastboot_fail(reason, result);
+	ack_failed_write(header, peer);
+}
+
+static void send_progress(const struct fastboot_header *header, void *peer)
+{
+	char response[FASTBOOT_RESPONSE_LEN];
+
+	fastboot_response("INFO", response, "%s", progress_message ?: "");
+	read_answered = true;
+	reply(header, response, -1, peer);
+}
+
+static void fastboot_udp_progress(const char *msg)
+{
+	if (state != UDP_RUNNING || !initialized)
 		return;
+
+	progress_message = msg;
+	if (!read_answered)
+		send_progress(&command_read, session_peer);
+	poll_rx();
+	progress_message = NULL;
+}
+
+bool fastboot_udp_input(const u8 *packet, unsigned int len, void *sender, bool same_peer)
+{
+	struct fastboot_header header;
+	u16 version, packet_size, seq;
+
+	if (len < sizeof(header) || len > FASTBOOT_UDP_PACKET_SIZE)
+		return false;
+	memcpy(&header, packet, sizeof(header));
+	packet += sizeof(header);
+	len -= sizeof(header);
+	seq = be16_to_cpu(header.seq);
+	if (header.flags & ~FASTBOOT_UDP_CONTINUATION ||
+	    (header.id != FASTBOOT_FASTBOOT && header.flags))
+		return false;
+
+	if (header.id == FASTBOOT_QUERY) {
+		__be16 next = cpu_to_be16(sequence_number);
+
+		if (len)
+			return false;
+		send_uncached(&header, &next, sizeof(next), sender);
+		return false;
 	}
 
-	response_header.seq = htons(response_header.seq);
-	memcpy(packet, &response_header, sizeof(response_header));
-	packet += sizeof(response_header);
+	if (header.id == FASTBOOT_INIT) {
+		if (len != 4)
+			return false;
+		version = get_unaligned_be16(packet);
+		packet_size = get_unaligned_be16(packet + 2);
+		if (!version || packet_size < FASTBOOT_UDP_MIN_PACKET_SIZE)
+			return false;
+	} else if (header.id != FASTBOOT_FASTBOOT) {
+		static const char error[] = "An error occurred.";
 
-	switch (header.id) {
-	case FASTBOOT_QUERY:
-		tmp = htons(sequence_number);
-		memcpy(packet, &tmp, sizeof(tmp));
-		packet += sizeof(tmp);
-		break;
-	case FASTBOOT_INIT:
-		if (cmd == FASTBOOT_COMMAND_DOWNLOAD)
+		header.id = FASTBOOT_ERROR;
+		send_uncached(&header, error, sizeof(error) - 1, sender);
+		return false;
+	} else if (!initialized || !same_peer || sizeof(header) + len > max_packet_size) {
+		return false;
+	}
+
+	if (seq != sequence_number) {
+		if (seq == (u16)(sequence_number - 1) && same_peer &&
+		    last_packet_len && header.id == last_packet.header.id)
+			send_cached(sender);
+		return false;
+	}
+	if (boot_action >= 0)
+		return false;
+
+	if (header.id == FASTBOOT_INIT) {
+		if (state == UDP_RUNNING) {
+			/* Reserve this sequence for the Init retry after the command returns. */
+			initialized = false;
+			return false;
+		}
+		/* Abandon data from a download that did not finish. */
+		if (state == UDP_DOWNLOAD)
 			fastboot_data_reset();
-		cmd = -1;
-		pending_command = false;
-		packet_size = min_t(u16, PACKET_SIZE, get_unaligned_be16(fastboot_data + 2));
+		state = UDP_COMMAND;
+		command_len = 0;
 		initialized = true;
-		tmp = htons(udp_version);
-		memcpy(packet, &tmp, sizeof(tmp));
-		packet += sizeof(tmp);
-		tmp = htons(packet_size);
-		memcpy(packet, &tmp, sizeof(tmp));
-		packet += sizeof(tmp);
+		max_packet_size = min_t(u16, packet_size, FASTBOOT_UDP_PACKET_SIZE);
+		put_unaligned_be16(1, last_packet.data);
+		put_unaligned_be16(max_packet_size, last_packet.data + sizeof(u16));
+		cache_reply(&header, 2 * sizeof(u16), -1, sender);
+		return true;
+	}
+
+	switch (state) {
+	case UDP_COMMAND:
+		if (len >= sizeof(command) - command_len) {
+			command_len = 0;
+			fail_write(&header, "Fastboot command too long", sender);
+			break;
+		}
+		memcpy(command + command_len, packet, len);
+		command_len += len;
+		command[command_len] = '\0';
+		if (!header.flags && command_len)
+			state = UDP_READY;
+		reply(&header, "", -1, sender);
+		break;
+	case UDP_READY:
+		if (len) {
+			command_len = 0;
+			fail_write(&header, "Unexpected Fastboot data", sender);
+		} else if (!header.flags) {
+			command_read = header;
+			state = UDP_QUEUED;
+		}
+		break;
+	case UDP_RUNNING:
+		if (!len && !header.flags)
+			send_progress(&header, sender);
+		break;
+	case UDP_DISCARD:
+		ack_failed_write(&header, sender);
 		break;
-	case FASTBOOT_ERROR:
-		memcpy(packet, error_msg, strlen(error_msg));
-		packet += strlen(error_msg);
+	case UDP_RESULT:
+		if (!len && !header.flags)
+			send_result(&header, sender);
 		break;
-	case FASTBOOT_FASTBOOT:
-		if (cmd == FASTBOOT_COMMAND_DOWNLOAD) {
-			if (!fastboot_data_len && !fastboot_data_remaining()) {
-				fastboot_data_complete(response);
+	case UDP_DOWNLOAD:
+		if (len) {
+			fastboot_data_download(packet, len, result);
+			if (result[0]) {
+				fastboot_data_reset();
+				ack_failed_write(&header, sender);
 			} else {
-				fastboot_data_download(fastboot_data,
-						       fastboot_data_len,
-						       response);
+				reply(&header, "", -1, sender);
 			}
-		} else if (!pending_command) {
-			strlcpy(command, fastboot_data,
-				min((size_t)fastboot_data_len + 1,
-				    sizeof(command)));
-			pending_command = true;
+		} else if (!fastboot_data_remaining()) {
+			fastboot_data_complete(result);
+			send_result(&header, sender);
 		} else {
-			cmd = fastboot_handle_command(command, response);
-			pending_command = false;
-
-			if (!strncmp(FASTBOOT_MULTIRESPONSE_START, response, 4)) {
-				while (1) {
-					/* Call handler to obtain next response */
-					fastboot_multiresponse(cmd, response);
-
-					/*
-					 * Send more responses or break to send
-					 * final OKAY/FAIL response
-					 */
-					if (strncmp("OKAY", response, 4) &&
-					    strncmp("FAIL", response, 4))
-						fastboot_udp_send_response(response);
-					else
-						break;
-				}
-			}
+			reply(&header, "", -1, sender);
 		}
-		/*
-		 * Sent some INFO packets, need to update sequence number in
-		 * header
-		 */
-		if (header.seq != sequence_number) {
-			response_header.seq = htons(sequence_number);
-			memcpy(packet_base, &response_header,
-			       sizeof(response_header));
+		break;
+	case UDP_MORE:
+		if (len) {
+			fail_write(&header, "Unexpected Fastboot data", sender);
+		} else {
+			fastboot_multiresponse(command_id, result);
+			send_result(&header, sender);
 		}
-		/* Write response to packet */
-		memcpy(packet, response, strlen(response));
-		packet += strlen(response);
 		break;
-	default:
-		pr_err("ID %d not implemented.\n", header.id);
-		return;
-	}
-
-	len = packet - packet_base;
-
-	if (header.id != FASTBOOT_QUERY) {
-		last_packet_len = len;
-		memcpy(last_packet, packet_base, len);
+	case UDP_QUEUED:
+		break;
 	}
-	fastboot_udp_output(packet_base, len);
 
-	fastboot_handle_boot(cmd, strncmp("OKAY", response, 4) == 0);
-
-	if (!strncmp("OKAY", response, 4) || !strncmp("FAIL", response, 4))
-		cmd = -1;
+	return false;
 }
 
-/**
- * fastboot_udp_input() - Process an incoming UDP payload.
- *
- * @packet: Pointer to incoming UDP packet
- * @len: Packet length
- */
-void fastboot_udp_input(uchar *packet, unsigned int len)
+int fastboot_udp_run_pending(void)
 {
-	struct fastboot_header header;
-	char fastboot_data[DATA_SIZE] = {0};
-	unsigned int fastboot_data_len = 0;
+	int action;
 
-	if (len < sizeof(struct fastboot_header) || len > PACKET_SIZE)
-		return;
-	memcpy(&header, packet, sizeof(header));
-	header.flags = 0;
-	header.seq = ntohs(header.seq);
-	packet += sizeof(header);
-	len -= sizeof(header);
-	if (header.id == FASTBOOT_INIT &&
-	    (len != 4 || !get_unaligned_be16(packet) || get_unaligned_be16(packet + 2) < 512))
-		return;
-	if (header.id == FASTBOOT_FASTBOOT && (!initialized || len + sizeof(header) > packet_size))
-		return;
+	if (state == UDP_QUEUED) {
+		state = UDP_RUNNING;
+		read_answered = false;
+		result[0] = '\0';
+		if (poll_rx)
+			fastboot_set_progress_callback(fastboot_udp_progress);
+		command_id = fastboot_handle_command(command, result);
+		fastboot_set_progress_callback(NULL);
+		command_len = 0;
 
-	switch (header.id) {
-	case FASTBOOT_QUERY:
-		fastboot_send(header, fastboot_data, 0, 0);
-		break;
-	case FASTBOOT_INIT:
-	case FASTBOOT_FASTBOOT:
-		fastboot_data_len = len;
-		if (len > 0)
-			memcpy(fastboot_data, packet, len);
-		if (header.seq == sequence_number) {
-			fastboot_send(header, fastboot_data,
-				      fastboot_data_len, 0);
-			sequence_number++;
-		} else if (last_packet_len && header.seq == (u16)(sequence_number - 1) &&
-			   header.id == last_packet[0]) {
-			/* Retransmit last sent packet */
-			fastboot_send(header, fastboot_data,
-				      fastboot_data_len, 1);
+		if (!initialized) {
+			state = UDP_COMMAND;
+			return -1;
 		}
-		break;
-	default:
-		pr_err("ID %d not implemented.\n", header.id);
-		header.id = FASTBOOT_ERROR;
-		fastboot_send(header, fastboot_data, 0, 0);
-		break;
+		if (!strncmp(result, FASTBOOT_MULTIRESPONSE_START, 4))
+			fastboot_multiresponse(command_id, result);
+		if (read_answered)
+			state = UDP_RESULT;
+		else
+			send_result(&command_read, session_peer);
 	}
+
+	action = boot_action;
+	boot_action = -1;
+	return action;
 }
 
-void fastboot_udp_init(void)
+void fastboot_udp_init(void *peer, fastboot_udp_output_fn output, void (*poll)(void))
 {
+	session_peer = peer;
+	send_packet = output;
+	poll_rx = poll;
+	initialized = false;
 	sequence_number = 1;
 	last_packet_len = 0;
-	initialized = false;
-	pending_command = false;
-	cmd = -1;
-	if (IS_ENABLED(CONFIG_FASTBOOT_FLASH))
-		fastboot_set_progress_callback(fastboot_timed_send_info);
+	cached_action = -1;
+	boot_action = -1;
+	command_len = 0;
+	state = UDP_COMMAND;
 }
diff --git a/net/fastboot_udp.c b/net/fastboot_udp.c
index ef96c4dd6e9..ac72e32cfa7 100644
--- a/net/fastboot_udp.c
+++ b/net/fastboot_udp.c
@@ -4,29 +4,48 @@
  */
 
 #include <net.h>
+#include <fastboot.h>
 #include <net/fastboot_udp.h>
 
-static struct in_addr fastboot_remote_ip;
-static int fastboot_remote_port;
-static int fastboot_our_port;
+struct fastboot_peer {
+	struct in_addr ip;
+	u16 port;
+	u8 mac[ETH_ALEN];
+};
 
-bool fastboot_udp_output(const u8 *packet, unsigned int len)
+static struct fastboot_peer client;
+
+static void fastboot_udp_receive(void)
 {
+	eth_rx();
+}
+
+static bool fastboot_udp_output(void *dest, const u8 *packet, unsigned int len)
+{
+	struct fastboot_peer *peer = dest;
+	int ret;
+
 	memcpy(net_tx_packet + net_eth_hdr_size() + IP_UDP_HDR_SIZE, packet, len);
-	return net_send_udp_packet(net_server_ethaddr, fastboot_remote_ip,
-				   fastboot_remote_port, fastboot_our_port, len) >= 0;
+	ret = net_send_udp_packet(peer->mac, peer->ip, peer->port,
+				  CONFIG_UDP_FUNCTION_FASTBOOT_PORT, len);
+	/* Legacy Ethernet drivers may return the transmitted byte count. */
+	return ret >= 0;
 }
 
 static void fastboot_handler(uchar *packet, unsigned int dport,
 			     struct in_addr sip, unsigned int sport,
 			     unsigned int len)
 {
-	if (dport != fastboot_our_port)
+	const struct ethernet_hdr *eth = (const void *)net_rx_packet;
+	struct fastboot_peer sender = { .ip = sip, .port = sport };
+	bool same_peer = sip.s_addr == client.ip.s_addr && sport == client.port;
+
+	if (dport != CONFIG_UDP_FUNCTION_FASTBOOT_PORT || !is_valid_ethaddr(eth->et_src))
 		return;
 
-	fastboot_remote_ip = sip;
-	fastboot_remote_port = sport;
-	fastboot_udp_input(packet, len);
+	memcpy(sender.mac, eth->et_src, ETH_ALEN);
+	if (fastboot_udp_input(packet, len, &sender, same_peer))
+		client = sender;
 }
 
 void fastboot_udp_start_server(void)
@@ -34,10 +53,14 @@ void fastboot_udp_start_server(void)
 	printf("Using %s device\n", eth_get_name());
 	printf("Listening for fastboot command on %pI4\n", &net_ip);
 
-	fastboot_our_port = CONFIG_UDP_FUNCTION_FASTBOOT_PORT;
-	fastboot_udp_init();
+	fastboot_udp_init(&client, fastboot_udp_output, fastboot_udp_receive);
 	net_set_udp_handler(fastboot_handler);
+}
+
+void fastboot_udp_poll(void)
+{
+	int command = fastboot_udp_run_pending();
 
-	/* zero out server ether in case the server ip has changed */
-	memset(net_server_ethaddr, 0, 6);
+	if (fastboot_is_boot_command(command))
+		fastboot_handle_boot(command, true);
 }
diff --git a/net/net.c b/net/net.c
index f46cfee7129..7f8349a6562 100644
--- a/net/net.c
+++ b/net/net.c
@@ -622,6 +622,9 @@ restart:
 		 *	errors that may have happened.
 		 */
 		eth_rx();
+		if (CONFIG_IS_ENABLED(UDP_FUNCTION_FASTBOOT) &&
+		    protocol == FASTBOOT_UDP)
+			fastboot_udp_poll();
 #if defined(CONFIG_PROT_TCP)
 		tcp_streams_poll();
 #endif

-- 
2.53.0

