Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7463A606A32D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 18:14:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=M0/dCDJQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gFJ1fRY8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4C3AF80DB5;
	Mon,  7 Dec 2026 18:14:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UBDdyYqMIsrl; Mon,  7 Dec 2026 18:14:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E0DC480D9F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796667285;
	b=WLFQDLZfnptw5dVBRknKJitB1NsBKRyi3lqXx4cj0goqDP9h1fpVobJLabhyODmDsVZl
	 GvZxuvjvWUtXDBureO7eCJZvVTXpYSG5HBpDtft2xKBGkZc9pibag1ZQOabGuBkGngwTg
	 JhHnVRw3hxiar+f76rxeNBOfSLHlelZ3RVdbWCwfMOhPAHLyRiuloUI+izIAVxRRH3duO
	 dOA6WgRsI5e1yORzmZB2BWFCFnE6dFr0ier6cox0sHbOVmFLegKqKF4lIWPr13EKYfcMy
	 GWiPV7Lit5KfGEKxkdWS1ImTMfnCHb3fpnI4HfwGGPxO264xKJ3NL5ANq2WsRoUdycg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796667285;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=/mD6JmiEgmw37lyJ2mZzNhLuJ4wr4hIiqZZpt+0fTtg=;
	b=igbraAH+c4XVZt4caAQcS/ieS9JFTYXVrYr7lQt943ELvENd158yomcsf6oh7oWANLVY
	 bRX+sR+XmDnTM/ax4Kses1TdEQbbVXPSr5IgapXL50SJZgGEzf3sfa82HrmPmZhF80+Vt
	 s9h+7rxt5UCNNCBuUh4aI/K5FMLUYXbm2iH9Ch8FYsORJ3JvrQrHHWdnTI9kFcYjgq3Cu
	 OMcLZJROYwK4SkXvH4unWMV96VlQzcGTli6rOXsr3gKW/9woiQOmsz01tqF3swaPoqOSx
	 3FIR6n1J5OL7q1TUo9OlU/RG3bo7z4F9NmsRLyhXzAOnA54oQbRhhu5kC/O1vfuFF1g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796667285;
	bh=/mD6JmiEgmw37lyJ2mZzNhLuJ4wr4hIiqZZpt+0fTtg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=M0/dCDJQZT447/gCWngi+gUaCqKyFkzhIo9MpUglAX95hxKHs/uHfVVqtMB1osQJz
	 HoB0fwwudDpSu7rBjq+MgncW/Bnk2h/e7k5lERf5Ub5cBZb08GBdVyn6DRdFKBk9gI
	 BF5q/hq++mTL74o0LjmZ3YV+PdekYehbsUAoRB8iyuk0eQ7xtmkwOCO01qOO8f6Qva
	 wY8ABFH4udFUT2vUNkKtfwuOsBQ0VwRtaetUGahsFRiONgKHLXE0dkJRvDlWcmJxM5
	 5FknYx2FjxZflbcFMvkszQZ6tFQ97UTD4JLKLqJ+GkeXbug8HY7MhrEfBGBZ6D5Wvj
	 KOuKHl+apPo3A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E0DC480D9F;
	Mon,  7 Dec 2026 18:14:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 67F84B6C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:14:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 058014072C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:14:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XlhZreJDl279 for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 18:14:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7346D406DD
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32b; helo=mail-ot1-x32b.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=gFJ1fRY8
Received: from mail-ot1-x32b.google.com (mail-ot1-x32b.google.com
 [IPv6:2607:f8b0:4864:20::32b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7346D406DD
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:14:39 +0000 (UTC)
Received: by mail-ot1-x32b.google.com with SMTP id
 46e09a7af769-86288992de5so76325a34.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 10:14:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796667279; x=1797272079;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/mD6JmiEgmw37lyJ2mZzNhLuJ4wr4hIiqZZpt+0fTtg=;
 b=gFJ1fRY84//ygr4qi176RKWm0QDSXtWfZMWAjlX0z74tUZnDXVz5oeLVg0PBnVlG4z
 k19TFau0k0vh7b5Lxkllcm6NRabAUbbYnqzvOnJmbWEXd5fYmlwJlU3XId/MT/TX9Q0E
 FTmq+5Vt1qcHhAabx9mUdN4mT97sBN+C/HLXl7M9C0JD9fto/7Sldf4xSSnTd12NmSYx
 o/pFH1QBhgeiEkAl3O2t8kgapDap2rDRx9uEeBrdB/CsMuWP/CdaTSL3HlVX17DUqFsr
 N9GGkqPBgvBgIjm9O1IlR5Ua18t+CPjx0bbrQM+ni21cj8icNljiMFGV1L8YbaR7/SmN
 0hXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796667279; x=1797272079;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/mD6JmiEgmw37lyJ2mZzNhLuJ4wr4hIiqZZpt+0fTtg=;
 b=r4SU9XzkXPFmKaE1B+14Yr2X+Hja7p/tPsNUDsoQBCUh9zLAD5X1HTSBZznquXbz3D
 nEGKfbFJ4MPhd4mu80HOoqDTKx2H5AqUOfKr8s+gcUZt6nSPkkhwPxgsy2+Pqq270O/r
 +OymbNT3mVMrUSo+0oni/EtEYf4s5tYOFbgInG8/Jy8wnN6Ohe7aNZbTtbYn5Y5H3bHU
 9t7qTYuWTPvDuq3drYmBL5oNcR3v5VHJmUpowvEGZcKvev1I0sgxaamu/wOImbvxF7Fs
 wqPDOi0KajiLJ8lK2x9BPEb74vB9WR44MLOS7Am6NRcmP/ZoxfZyhyM4tQLppUAr2YvK
 Y4sQ==
X-Gm-Message-State: APuU4Z9n9h8XhY9g1OyeoHYv89HnxtFFC2a7hqGCXkx/tBbBfMellYgH
 tqsRvey2fczqDibsyg88/BarKn9mEfnLm9EMGVpbeB94UFg34qy2krKE
X-Gm-Gg: AZFdTZeVfR2Hdjtqd5bhjwnqEXJCFswL8o+mcmNowN3/lrdSGtP3iCKDSzbFi8t1t9/
 lEd0lecO5XtidE4lVVFH1aAe4cBjTUXMTCYoV4Sgmvuh4u405UUOkZJqXc1r1mKc/wWact3ESK2
 wZR2tjsmeE6HM4h+WRxF6iYvJXFwtPefnmhJkpkQlW/zOzAYEC0A5xh84VzjNhX2MMXTHWj2Fd8
 yacuJpYla7vuTevuqmzEZZAYVxOodCNDy59wSzkyjxuTtE+nj1lnN0pvVikV8nvXbjJUXEsGoXD
 1HH42xvzELNooH+icTVLFb95fVwnbAD5OZVMZrHa6iZ9emPbVxEeM2ZEWkqBBIB5ziD2aj06/Yw
 2+cI0AaXLQfhPOrqNFWgf39N1MeKr3AKj1FTXgUdgXf53nhdTHWgN2HIOERmxr9fMC6MLisZd19
 Y5WkPov/mfz1jEGFiaAzG1P83H7p6fIwGs7AQG1QO5ILmEDFETT2+5sRn8ZOdoUsH+w1ZadT4OZ
 6HXM+PWD+BI4+49G+dbsIAxrK0f3S3b5JQE9LBH0w1Mpwap/IjuQRQ2O84CkMb8nFfg8rOadchb
 jB0d6RbX29lgyBj/WAiZz9RJMwAsr6ffnvFGXFHHYUVME8nCn96KZV7SvwkfjSBEKK3tCZ6RTgb
 KnRc2+oSG1obOpY3xHQSg4nXfoLl4j52OPOsNd5OxcI5xjUEwAJYLdkZi+ph1dznecAouuqn+1T
 QgGCgvugXe/73BGE97Z0H8ar77f8Gl8hcDtnAWBBSFmbrl33c0/b9DOnk=
X-Received: by 2002:a05:6830:2702:b0:861:5924:c305 with SMTP id
 46e09a7af769-8642a1eb6e4mr319300a34.3.1796667278859; 
 Mon, 07 Dec 2026 10:14:38 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f815f267sm11798774a34.2.2026.12.07.10.14.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 10:14:38 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 11:14:07 -0700
Subject: [PATCH v4 01/11] net: fastboot: separate the UDP protocol from the
 network stack
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-submit-lwip-fastboot-v1-v4-1-32df5fe57584@gmail.com>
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

Move the Fastboot UDP packet handling into a common file and leave the
legacy network calls in a transport wrapper. This keeps the current
protocol behavior while allowing another network stack to provide the
packet buffer and transmission operations.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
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

