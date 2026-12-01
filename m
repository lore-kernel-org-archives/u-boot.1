Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25057606A320
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 21:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=N4frYt12;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q6xDcQIm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 03E5181E85;
	Tue,  1 Dec 2026 21:33:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qe0DmwKjnzdV; Tue,  1 Dec 2026 21:33:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A0AE280DE1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796160803;
	b=Goer/3ZLhRSSGM6gjZ50m6NT6QV3gr23aHYF4cySEux2IbccQ6cRHP387OtVxsyxKcBD
	 mXvFEwpv47HiRXmJz6D5uTOovFj7PD6c3A1qV5Nep6uk8L5EP8sQ3HNc5pQvmlGLcH0pv
	 IrhmAIMoO3I1iBf2mKEDnepXKvUXZ5b8IgbWcR2lWQUiEkqaBX97VWs3RW+AzrPoLLUuz
	 HVDT4NqpmBSHClfh/rFGmRg2BU2JtuClXym0n+Zu3wdudzB45rzRBOfdEc+rnG07PB4bp
	 UfCy65KRmujK9WEvAZXjrzQ6l+lwwFUyjY41TPbLivyUD2PEzcvBncfpvrVVN1rvYVw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796160803;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=kS6sI0fpewiVOYkYvUtXV+CB65ihcRM6ZtkahZx/9mg=;
	b=qE5jTQlg58+2BGWegaMWdKW0ZfhxS6r5oPCyZ7Z6fcgUd/9Wa4HLZiKumb8WMIW7VKGZ
	 B4YkmqSSoMhH4HIaUmyQLV0qIZ+A/Abhjk6cbchdCHxqRFr0XpsgQGnWfS0s6Ys6ctNrQ
	 7+YOIlc0nEUzl0FHtlVVXwkoQ11rw6H5xc1VDB46ExEEnySae3MX3JQQavz97R/hUvqh8
	 +pLD249OXBOPAmb4juMUvZ8VqLzy0BAUD7vTgmQTRKhvY4IPka5tue2EMrHPNaj9m3n/g
	 dK5wTVRcTkKKeO2o20TKUo4TU/No4ArTA+pAOLQPHv9XcSSH2iesvYhMFjdy6eHHmQg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796160803;
	bh=kS6sI0fpewiVOYkYvUtXV+CB65ihcRM6ZtkahZx/9mg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=N4frYt12zC2E+AeKlBFKls8H8ZlwauzRVDSyR9gjUHboGPhyOxKbfEXxVw2TToIgw
	 JgU3m07q8718dMPrSYMrQQUX6N120M+iDlcTxqUuJ/OI2w/Lk+AcXa9dsfUt+uKnO4
	 Xa70BKpgXQzfSzU2YcKtFid+gJqeUV4Ts6eLwK8q9gwF/f+JYsX4MbqMMO4bwFAVXD
	 uWC1G4X225yUszKBC4lSf9S4yioNPal4cXmEJNd6dqMqASO+co6+iGv5RsS7qrD81T
	 NHsWcmTOKa7ZpLSRVnqwWgsjoQaooxOE8acc2Nr60lmcn8air2MlvsA/U2HqwMxsla
	 XDPwcn89IMgdQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A0AE280DE1;
	Tue,  1 Dec 2026 21:33:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 63DB6472
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4969E608D5
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w8q3gzaGzgu4 for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 21:33:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E50276089F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2f; helo=mail-oo1-xc2f.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Q6xDcQIm
Received: from mail-oo1-xc2f.google.com (mail-oo1-xc2f.google.com
 [IPv6:2607:f8b0:4864:20::c2f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E50276089F
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:20 +0000 (UTC)
Received: by mail-oo1-xc2f.google.com with SMTP id
 006d021491bc7-6b8e2d8df4fso7083129eaf.1
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 13:33:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796160799; x=1796765599;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kS6sI0fpewiVOYkYvUtXV+CB65ihcRM6ZtkahZx/9mg=;
 b=Q6xDcQImMbRCuNsdG/upuDFboeQ1pgcGpeLFfwnXrpXZzn6MdfWc1/CMQa61rU2aoy
 zgdRbKP8bhqnJRNpw8PPaI85iWbx6KANBGrM+fJ9A+ss61UAn5SBdxN9Sqn0PS6Irnel
 G6EZAbprpVtW6l7P9xK0KlJwjLE/W9UU7gTjbXl13UZsp7jtl+BrEGHZ0d77kpE+3E54
 uvPqjVSczM6cnCqPTc/Ll8nUEAxfr63NN6asEYRk3GYcf+lkLpX7IvO5StsSFW0ipnpb
 SeIeWpYqQioS6a9w2HOZDNGVVucxkHebk2d8IRk7rpZz8r3MtWQaElLjJ5jAZlk3hD+e
 cfVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796160799; x=1796765599;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kS6sI0fpewiVOYkYvUtXV+CB65ihcRM6ZtkahZx/9mg=;
 b=LHbomDJtFD3Hy7MSIRwoYS0EFXngYl8BdfewYNa4QZ8W7SsY8vvw6jhbN0x6/VRYH+
 yolI/RT6qwuQ71gejx2cK/sPfUyWdxFH1YL/BEuIUMerd0MiXKxfWN1xV31v1Y/ou1rQ
 YWYNM70jfKk7AMEUR+Y6GpdBWBc+WldLdMl6kYQKeaQ8wREp6KuLuaQxkekhYuZQHpPV
 eFVXGtiG6KsaL72AP8WYty9rGaMvWRSR2DOt1gxKKYMxNsOcMzSo0LMLfZxNvS7cHdur
 h7JzEyt8qflgmX8yM9At9Fsrz2rOUGCNK4jb52qgimnqKsrh3dORuCQC9F0paSXFxtUS
 I/pg==
X-Gm-Message-State: APuU4Z9amxVe7wj7T7OgKbTjrzlQsqrCTars6JwX5nmErXLtbG5wZbxG
 ZzOnes3QzfwZpgkLfPheuBpo4BY+/0LyPJ3GKHawcqrxnN529P/sb1Zy
X-Gm-Gg: AZFdTZfwBhN2K2ZBmvoxzWYbxTWMNmab6H0Hchjm/fFjOHlH4ahfjDVIZHmda7omWEg
 WkROuHSy0UY0lEQ5TWIr/D55PfSOpqDxwrLVVAA0bg44ZIUaQKOpymtGzk72Qx56P8K3/Y7vUZy
 8nYHJrnKCJtmW4C2P9TBBGgm9oAMWMihebhVCek1RhIwime7yc91WrD7j3zo/prZ4pdoouFFOh6
 1KkdmB4w/crDuLVZn6/o2pDjQgpM3bhAenYs7xHM41vPb3W+WXDyq+i4xt0xz0/oBANt7piRO3t
 paosV/Xhyu28V8OXF8XfHn6wy7pK2k7/YhRqooQjGGAIBBRK7GCXCn27bOZmyC4zebhiQhzpkRy
 MEl1KtwSocQ0SX8AULrEMz0OXWr+CAtK8YgQTHaccyeya5CYeLjtNrH2NnDDoLmezgzQ0NrBvK9
 7+TmdFa/c3860gzgBsac1ns0WGNtBw2ZWSf08UdAoKsz1bqHPFNQqBHepci8nGFlq+lB3kuQdsp
 jylWTDV7w33AnO+pKk3xEsQnNwpsys3dPL67nx7NF6lEx7oK3qgC3LkGAESgbLZPZCGznnfQHBi
 bB0eEe2IsCyQ/M/STDUrhFDXyB2yN0PvBP9YM56mKiuPqLrA58Wpqf7SJJASHN6l1F5LI6DrJKt
 v/svM9OF+Z37wQnf9+DkO+q2m7Gn7iMyQHq7hvmQhKvOhB1gNsc4mZIFymTqcL9dyRWs4o+XOpf
 hrfe6Enoe8pcGC2Wb+IEIAWT8ww6EtNMf7lsd6hsS9DeEntWCZJNpiqA==
X-Received: by 2002:a05:6820:1ca9:b0:71b:7bb3:945d with SMTP id
 006d021491bc7-71b7bb39fc1mr20194401eaf.29.1796160799345; 
 Tue, 01 Dec 2026 13:33:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8639242b7eesm11415237a34.24.2026.12.01.13.33.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 13:33:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 01 Dec 2026 14:32:42 -0700
Subject: [PATCH v3 01/11] net: fastboot: separate the UDP protocol from the
 network stack
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-submit-lwip-fastboot-v1-v3-1-bcde28f6d2f2@gmail.com>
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

Move the Fastboot UDP packet handling into a common file and leave the
legacy network calls in a transport wrapper. This keeps the current
protocol behavior while allowing another network stack to provide the
packet buffer and transmission operations.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 MAINTAINERS                |   1 +
 include/net/fastboot_udp.h |   7 ++
 net/Makefile               |   2 +-
 net/fastboot-udp-common.c  | 274 +++++++++++++++++++++++++++++++++++++++++++++
 net/fastboot_udp.c         | 268 +-------------------------------------------
 5 files changed, 288 insertions(+), 264 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 23711e5c41d..5b348975e47 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1043,6 +1043,7 @@ F:	include/net/fastboot_tcp.h
 F:	include/net/fastboot_udp.h
 F:	drivers/fastboot/
 F:	drivers/usb/gadget/f_fastboot.c
+F:	net/fastboot-udp-common.c
 F:	net/fastboot_tcp.c
 F:	net/fastboot_udp.c
 F:	test/dm/fastboot.c
diff --git a/include/net/fastboot_udp.h b/include/net/fastboot_udp.h
index d4382c0a0e0..b50863964f5 100644
--- a/include/net/fastboot_udp.h
+++ b/include/net/fastboot_udp.h
@@ -11,4 +11,11 @@
  */
 void fastboot_udp_start_server(void);
 
+/* Transport hooks used by the common UDP protocol engine. */
+uchar *fastboot_udp_tx_buffer(void);
+void fastboot_udp_output(unsigned int len);
+
+void fastboot_udp_input(uchar *packet, unsigned int len);
+void fastboot_udp_init(void);
+
 #endif /* __NET_FASTBOOT_H__ */
diff --git a/net/Makefile b/net/Makefile
index 929b9ae9874..ad385516700 100644
--- a/net/Makefile
+++ b/net/Makefile
@@ -22,7 +22,7 @@ obj-$(CONFIG_CMD_PCAP) += pcap.o
 obj-$(CONFIG_CMD_RARP) += rarp.o
 obj-$(CONFIG_CMD_SNTP) += sntp.o
 obj-$(CONFIG_CMD_TFTPBOOT) += tftp.o
-obj-$(CONFIG_$(PHASE_)UDP_FUNCTION_FASTBOOT)  += fastboot_udp.o
+obj-$(CONFIG_$(PHASE_)UDP_FUNCTION_FASTBOOT)  += fastboot_udp.o fastboot-udp-common.o
 obj-$(CONFIG_$(PHASE_)TCP_FUNCTION_FASTBOOT)  += fastboot_tcp.o
 obj-$(CONFIG_CMD_WOL)  += wol.o
 obj-$(CONFIG_PROT_UDP) += udp.o
diff --git a/net/fastboot-udp-common.c b/net/fastboot-udp-common.c
new file mode 100644
index 00000000000..95f2fa310dd
--- /dev/null
+++ b/net/fastboot-udp-common.c
@@ -0,0 +1,274 @@
+// SPDX-License-Identifier: BSD-2-Clause
+/*
+ * Copyright (C) 2016 The Android Open Source Project
+ */
+
+#include <command.h>
+#include <fastboot.h>
+#include <net.h>
+#include <net/fastboot_udp.h>
+#include <linux/printk.h>
+
+enum {
+	FASTBOOT_ERROR = 0,
+	FASTBOOT_QUERY = 1,
+	FASTBOOT_INIT = 2,
+	FASTBOOT_FASTBOOT = 3,
+};
+
+struct __packed fastboot_header {
+	uchar id;
+	uchar flags;
+	unsigned short seq;
+};
+
+#define PACKET_SIZE 1024
+#define DATA_SIZE (PACKET_SIZE - sizeof(struct fastboot_header))
+
+/* Sequence number sent for every packet */
+static unsigned short sequence_number = 1;
+static const unsigned short packet_size = PACKET_SIZE;
+static const unsigned short udp_version = 1;
+
+/* Keep track of last packet for resubmission */
+static uchar last_packet[PACKET_SIZE];
+static unsigned int last_packet_len;
+
+/**
+ * fastboot_udp_send_response() - Send an response into UDP
+ *
+ * @response: Response to send
+ */
+static void fastboot_udp_send_response(const char *response)
+{
+	uchar *packet;
+	uchar *packet_base;
+	int len = 0;
+
+	struct fastboot_header response_header = {
+		.id = FASTBOOT_FASTBOOT,
+		.flags = 0,
+		.seq = htons(sequence_number)
+	};
+	++sequence_number;
+	packet = fastboot_udp_tx_buffer();
+	packet_base = packet;
+
+	/* Write headers */
+	memcpy(packet, &response_header, sizeof(response_header));
+	packet += sizeof(response_header);
+	/* Write response */
+	memcpy(packet, response, strlen(response));
+	packet += strlen(response);
+
+	len = packet - packet_base;
+
+	/* Save packet for retransmitting */
+	last_packet_len = len;
+	memcpy(last_packet, packet_base, last_packet_len);
+
+	fastboot_udp_output(len);
+}
+
+/**
+ * fastboot_timed_send_info() - Send INFO packet every 30 seconds
+ *
+ * @msg: String describing the reason for waiting
+ *
+ * Send an INFO packet during long commands based on timer. An INFO packet
+ * is sent if the time is 30 seconds after start. Else, noop.
+ */
+static void fastboot_timed_send_info(const char *msg)
+{
+	static ulong start;
+	char response[FASTBOOT_RESPONSE_LEN] = {0};
+
+	/* Initialize timer */
+	if (start == 0)
+		start = get_timer(0);
+	ulong time = get_timer(start);
+	/* Send INFO packet to host every 30 seconds */
+	if (time >= 30000) {
+		start = get_timer(0);
+		fastboot_response("INFO", response, "%s", msg);
+		fastboot_udp_send_response(response);
+	}
+}
+
+/**
+ * fastboot_send() - Sends a packet in response to received fastboot packet
+ *
+ * @header: Header for response packet
+ * @fastboot_data: Pointer to received fastboot data
+ * @fastboot_data_len: Length of received fastboot data
+ * @retransmit: Nonzero if sending last sent packet
+ */
+static void fastboot_send(struct fastboot_header header, char *fastboot_data,
+			  unsigned int fastboot_data_len, uchar retransmit)
+{
+	uchar *packet;
+	uchar *packet_base;
+	int len = 0;
+	const char *error_msg = "An error occurred.";
+	short tmp;
+	struct fastboot_header response_header = header;
+	static char command[FASTBOOT_COMMAND_LEN];
+	static int cmd = -1;
+	static bool pending_command;
+	char response[FASTBOOT_RESPONSE_LEN] = {0};
+
+	/*
+	 * We will always be sending some sort of packet, so
+	 * cobble together the packet headers now.
+	 */
+	packet = fastboot_udp_tx_buffer();
+	packet_base = packet;
+
+	/* Resend last packet */
+	if (retransmit) {
+		memcpy(packet, last_packet, last_packet_len);
+		fastboot_udp_output(last_packet_len);
+		return;
+	}
+
+	response_header.seq = htons(response_header.seq);
+	memcpy(packet, &response_header, sizeof(response_header));
+	packet += sizeof(response_header);
+
+	switch (header.id) {
+	case FASTBOOT_QUERY:
+		tmp = htons(sequence_number);
+		memcpy(packet, &tmp, sizeof(tmp));
+		packet += sizeof(tmp);
+		break;
+	case FASTBOOT_INIT:
+		tmp = htons(udp_version);
+		memcpy(packet, &tmp, sizeof(tmp));
+		packet += sizeof(tmp);
+		tmp = htons(packet_size);
+		memcpy(packet, &tmp, sizeof(tmp));
+		packet += sizeof(tmp);
+		break;
+	case FASTBOOT_ERROR:
+		memcpy(packet, error_msg, strlen(error_msg));
+		packet += strlen(error_msg);
+		break;
+	case FASTBOOT_FASTBOOT:
+		if (cmd == FASTBOOT_COMMAND_DOWNLOAD) {
+			if (!fastboot_data_len && !fastboot_data_remaining()) {
+				fastboot_data_complete(response);
+			} else {
+				fastboot_data_download(fastboot_data,
+						       fastboot_data_len,
+						       response);
+			}
+		} else if (!pending_command) {
+			strlcpy(command, fastboot_data,
+				min((size_t)fastboot_data_len + 1,
+				    sizeof(command)));
+			pending_command = true;
+		} else {
+			cmd = fastboot_handle_command(command, response);
+			pending_command = false;
+
+			if (!strncmp(FASTBOOT_MULTIRESPONSE_START, response, 4)) {
+				while (1) {
+					/* Call handler to obtain next response */
+					fastboot_multiresponse(cmd, response);
+
+					/*
+					 * Send more responses or break to send
+					 * final OKAY/FAIL response
+					 */
+					if (strncmp("OKAY", response, 4) &&
+					    strncmp("FAIL", response, 4))
+						fastboot_udp_send_response(response);
+					else
+						break;
+				}
+			}
+		}
+		/*
+		 * Sent some INFO packets, need to update sequence number in
+		 * header
+		 */
+		if (header.seq != sequence_number) {
+			response_header.seq = htons(sequence_number);
+			memcpy(packet_base, &response_header,
+			       sizeof(response_header));
+		}
+		/* Write response to packet */
+		memcpy(packet, response, strlen(response));
+		packet += strlen(response);
+		break;
+	default:
+		pr_err("ID %d not implemented.\n", header.id);
+		return;
+	}
+
+	len = packet - packet_base;
+
+	/* Save packet for retransmitting */
+	last_packet_len = len;
+	memcpy(last_packet, packet_base, last_packet_len);
+
+	fastboot_udp_output(len);
+
+	fastboot_handle_boot(cmd, strncmp("OKAY", response, 4) == 0);
+
+	if (!strncmp("OKAY", response, 4) || !strncmp("FAIL", response, 4))
+		cmd = -1;
+}
+
+/**
+ * fastboot_udp_input() - Process an incoming UDP payload.
+ *
+ * @packet: Pointer to incoming UDP packet
+ * @len: Packet length
+ */
+void fastboot_udp_input(uchar *packet, unsigned int len)
+{
+	struct fastboot_header header;
+	char fastboot_data[DATA_SIZE] = {0};
+	unsigned int fastboot_data_len = 0;
+
+	if (len < sizeof(struct fastboot_header) || len > PACKET_SIZE)
+		return;
+	memcpy(&header, packet, sizeof(header));
+	header.flags = 0;
+	header.seq = ntohs(header.seq);
+	packet += sizeof(header);
+	len -= sizeof(header);
+
+	switch (header.id) {
+	case FASTBOOT_QUERY:
+		fastboot_send(header, fastboot_data, 0, 0);
+		break;
+	case FASTBOOT_INIT:
+	case FASTBOOT_FASTBOOT:
+		fastboot_data_len = len;
+		if (len > 0)
+			memcpy(fastboot_data, packet, len);
+		if (header.seq == sequence_number) {
+			fastboot_send(header, fastboot_data,
+				      fastboot_data_len, 0);
+			sequence_number++;
+		} else if (header.seq == sequence_number - 1) {
+			/* Retransmit last sent packet */
+			fastboot_send(header, fastboot_data,
+				      fastboot_data_len, 1);
+		}
+		break;
+	default:
+		pr_err("ID %d not implemented.\n", header.id);
+		header.id = FASTBOOT_ERROR;
+		fastboot_send(header, fastboot_data, 0, 0);
+		break;
+	}
+}
+
+void fastboot_udp_init(void)
+{
+	if (IS_ENABLED(CONFIG_FASTBOOT_FLASH))
+		fastboot_set_progress_callback(fastboot_timed_send_info);
+}
diff --git a/net/fastboot_udp.c b/net/fastboot_udp.c
index d1479510d61..606ace1e89f 100644
--- a/net/fastboot_udp.c
+++ b/net/fastboot_udp.c
@@ -3,289 +3,34 @@
  * Copyright (C) 2016 The Android Open Source Project
  */
 
-#include <command.h>
-#include <fastboot.h>
 #include <net.h>
 #include <net/fastboot_udp.h>
-#include <linux/printk.h>
-
-enum {
-	FASTBOOT_ERROR = 0,
-	FASTBOOT_QUERY = 1,
-	FASTBOOT_INIT = 2,
-	FASTBOOT_FASTBOOT = 3,
-};
-
-struct __packed fastboot_header {
-	uchar id;
-	uchar flags;
-	unsigned short seq;
-};
-
-#define PACKET_SIZE 1024
-#define DATA_SIZE (PACKET_SIZE - sizeof(struct fastboot_header))
-
-/* Sequence number sent for every packet */
-static unsigned short sequence_number = 1;
-static const unsigned short packet_size = PACKET_SIZE;
-static const unsigned short udp_version = 1;
-
-/* Keep track of last packet for resubmission */
-static uchar last_packet[PACKET_SIZE];
-static unsigned int last_packet_len;
 
 static struct in_addr fastboot_remote_ip;
-/* The UDP port at their end */
 static int fastboot_remote_port;
-/* The UDP port at our end */
 static int fastboot_our_port;
 
-/**
- * fastboot_udp_send_response() - Send an response into UDP
- *
- * @response: Response to send
- */
-static void fastboot_udp_send_response(const char *response)
-{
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
-	packet = net_tx_packet + net_eth_hdr_size() + IP_UDP_HDR_SIZE;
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
-	/* Save packet for retransmitting */
-	last_packet_len = len;
-	memcpy(last_packet, packet_base, last_packet_len);
-
-	net_send_udp_packet(net_server_ethaddr, fastboot_remote_ip,
-			    fastboot_remote_port, fastboot_our_port, len);
-}
-
-/**
- * fastboot_timed_send_info() - Send INFO packet every 30 seconds
- *
- * @msg: String describing the reason for waiting
- *
- * Send an INFO packet during long commands based on timer. An INFO packet
- * is sent if the time is 30 seconds after start. Else, noop.
- */
-static void fastboot_timed_send_info(const char *msg)
+uchar *fastboot_udp_tx_buffer(void)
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
-	}
+	return net_tx_packet + net_eth_hdr_size() + IP_UDP_HDR_SIZE;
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
+void fastboot_udp_output(unsigned int len)
 {
-	uchar *packet;
-	uchar *packet_base;
-	int len = 0;
-	const char *error_msg = "An error occurred.";
-	short tmp;
-	struct fastboot_header response_header = header;
-	static char command[FASTBOOT_COMMAND_LEN];
-	static int cmd = -1;
-	static bool pending_command;
-	char response[FASTBOOT_RESPONSE_LEN] = {0};
-
-	/*
-	 * We will always be sending some sort of packet, so
-	 * cobble together the packet headers now.
-	 */
-	packet = net_tx_packet + net_eth_hdr_size() + IP_UDP_HDR_SIZE;
-	packet_base = packet;
-
-	/* Resend last packet */
-	if (retransmit) {
-		memcpy(packet, last_packet, last_packet_len);
-		net_send_udp_packet(net_server_ethaddr, fastboot_remote_ip,
-				    fastboot_remote_port, fastboot_our_port,
-				    last_packet_len);
-		return;
-	}
-
-	response_header.seq = htons(response_header.seq);
-	memcpy(packet, &response_header, sizeof(response_header));
-	packet += sizeof(response_header);
-
-	switch (header.id) {
-	case FASTBOOT_QUERY:
-		tmp = htons(sequence_number);
-		memcpy(packet, &tmp, sizeof(tmp));
-		packet += sizeof(tmp);
-		break;
-	case FASTBOOT_INIT:
-		tmp = htons(udp_version);
-		memcpy(packet, &tmp, sizeof(tmp));
-		packet += sizeof(tmp);
-		tmp = htons(packet_size);
-		memcpy(packet, &tmp, sizeof(tmp));
-		packet += sizeof(tmp);
-		break;
-	case FASTBOOT_ERROR:
-		memcpy(packet, error_msg, strlen(error_msg));
-		packet += strlen(error_msg);
-		break;
-	case FASTBOOT_FASTBOOT:
-		if (cmd == FASTBOOT_COMMAND_DOWNLOAD) {
-			if (!fastboot_data_len && !fastboot_data_remaining()) {
-				fastboot_data_complete(response);
-			} else {
-				fastboot_data_download(fastboot_data,
-						       fastboot_data_len,
-						       response);
-			}
-		} else if (!pending_command) {
-			strlcpy(command, fastboot_data,
-				min((size_t)fastboot_data_len + 1,
-				    sizeof(command)));
-			pending_command = true;
-		} else {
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
-		}
-		/*
-		 * Sent some INFO packets, need to update sequence number in
-		 * header
-		 */
-		if (header.seq != sequence_number) {
-			response_header.seq = htons(sequence_number);
-			memcpy(packet_base, &response_header,
-			       sizeof(response_header));
-		}
-		/* Write response to packet */
-		memcpy(packet, response, strlen(response));
-		packet += strlen(response);
-		break;
-	default:
-		pr_err("ID %d not implemented.\n", header.id);
-		return;
-	}
-
-	len = packet - packet_base;
-
-	/* Save packet for retransmitting */
-	last_packet_len = len;
-	memcpy(last_packet, packet_base, last_packet_len);
-
 	net_send_udp_packet(net_server_ethaddr, fastboot_remote_ip,
 			    fastboot_remote_port, fastboot_our_port, len);
-
-	fastboot_handle_boot(cmd, strncmp("OKAY", response, 4) == 0);
-
-	if (!strncmp("OKAY", response, 4) || !strncmp("FAIL", response, 4))
-		cmd = -1;
 }
 
-/**
- * fastboot_handler() - Incoming UDP packet handler.
- *
- * @packet: Pointer to incoming UDP packet
- * @dport: Destination UDP port
- * @sip: Source IP address
- * @sport: Source UDP port
- * @len: Packet length
- */
 static void fastboot_handler(uchar *packet, unsigned int dport,
 			     struct in_addr sip, unsigned int sport,
 			     unsigned int len)
 {
-	struct fastboot_header header;
-	char fastboot_data[DATA_SIZE] = {0};
-	unsigned int fastboot_data_len = 0;
-
 	if (dport != fastboot_our_port)
 		return;
 
 	fastboot_remote_ip = sip;
 	fastboot_remote_port = sport;
-
-	if (len < sizeof(struct fastboot_header) || len > PACKET_SIZE)
-		return;
-	memcpy(&header, packet, sizeof(header));
-	header.flags = 0;
-	header.seq = ntohs(header.seq);
-	packet += sizeof(header);
-	len -= sizeof(header);
-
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
-		} else if (header.seq == sequence_number - 1) {
-			/* Retransmit last sent packet */
-			fastboot_send(header, fastboot_data,
-				      fastboot_data_len, 1);
-		}
-		break;
-	default:
-		pr_err("ID %d not implemented.\n", header.id);
-		header.id = FASTBOOT_ERROR;
-		fastboot_send(header, fastboot_data, 0, 0);
-		break;
-	}
+	fastboot_udp_input(packet, len);
 }
 
 void fastboot_udp_start_server(void)
@@ -294,10 +39,7 @@ void fastboot_udp_start_server(void)
 	printf("Listening for fastboot command on %pI4\n", &net_ip);
 
 	fastboot_our_port = CONFIG_UDP_FUNCTION_FASTBOOT_PORT;
-
-	if (IS_ENABLED(CONFIG_FASTBOOT_FLASH))
-		fastboot_set_progress_callback(fastboot_timed_send_info);
-
+	fastboot_udp_init();
 	net_set_udp_handler(fastboot_handler);
 
 	/* zero out server ether in case the server ip has changed */

-- 
2.53.0

