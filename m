Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3BDA606A31C
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 06:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=u5+Td+BU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PylNbOvh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 62CB06064C;
	Sun, 29 Nov 2026 06:54:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gqJ3a_rbQhUU; Sun, 29 Nov 2026 06:54:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E8BC66061D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795935293;
	b=QpE/QmroXPOSipDq0hCCqQkjBpO6Cs8DeET69i8retSi/wd4bvSrF5RA3cef7f8rLrRX
	 buFs+fmJP0wN16vu07XfmRRbzm5oQZLlbef3qnsDHh2CO5sN+X1r5cXgG60HSB31UAKbP
	 aXnwgzcTzhpVxwSNDL/7KQxUvJ3Sa8f7POH5x8GlLfL+wEIvvkv9seKYOQ3IzHZNmVNfG
	 tc9pFdT+SQyVlPvEhl2nD5jQjpz2Rvzs1AafLQTP85LMrRa3A8DNYDxb1GX/3K7v6/mUV
	 JrCQjqoZag4jv0sPVLuKwufzbs1i7/jE3gePNSpX+uFVbJSmOjRuTX9m+WZJ13M/b7Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795935293;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=HhO6X+/Ft6AR07YTkusZUQmRTEjCW4T3i7Ss+KyfYsg=;
	b=GrFphNdcMlPR/bYzXX3KYSUe1sbaqadAaGPPdj6zzJDlPi14LAGeVWMtnFKS8xYtf1cg
	 cbhxUTMGBjqncKc7ShLp6Rbkbc+RX+jmO+efBX4WQeH9TPGoLj2gButmVaOv8WqRhBHxd
	 P9Evn1vynMlhPzMEBSb7ivfsWaW0ik8GrPNhgAD3CECVtw8SFLf6n5YfDhNPTRCDpmC9p
	 cxgtQ8ObBbByFe9X6ofSuhyZryDBhwDLDdklNDF/2Fr22FuRBFiVP25O/CSKKNnWNHskl
	 yGG+fToM/0K5a+G3Z4O+075WYz9IKc6Wjgi7cTmlV9pNvrCyewHLiVy/O8+anPbI7oA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PylNbOvh;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795935293;
	bh=HhO6X+/Ft6AR07YTkusZUQmRTEjCW4T3i7Ss+KyfYsg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=u5+Td+BUUQRrw3VYtnybNopUlIGnY/Ju+1qhKdadBl/j70pNuZfcCbbEkDXyYP53u
	 1Kk+3cLLRcuYlZM3WZ5E+Va407xDe7PwL/a8if8mKTH2h60a39vG4HOtLMJLsk3Qny
	 WVgDzSKnos37lywmX3JO1fTrQtO4WlRbpmPX2ertjEa+cdc+4KFd/StPPnDiF9ecTj
	 qPsZl/wXy6//xwRBcN3wIeuLi74D3fnqFqD6VArnOdFfkVKXT3+aAdlJyqgRta3QNJ
	 bFlF1aMXHTG6qK0QYap5dH60pYH20uGv5incTITMloa1e3FADjm2zbqJdiGoJHNXT+
	 tAiyaD7FOqETw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E8BC66061D;
	Sun, 29 Nov 2026 06:54:52 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C0BED49D
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:54:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A6DC660612
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:54:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ho7dcxagNgJe for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 06:54:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BAE9260615
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::32"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::32; helo=mail-oa1-x32.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=PylNbOvh
Received: from mail-oa1-x32.google.com (mail-oa1-x32.google.com
 [IPv6:2001:4860:4864:20::32])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BAE9260615
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:54:45 +0000 (UTC)
Received: by mail-oa1-x32.google.com with SMTP id
 586e51a60fabf-4a76f63b243so7491716fac.0
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:54:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795935284; x=1796540084;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HhO6X+/Ft6AR07YTkusZUQmRTEjCW4T3i7Ss+KyfYsg=;
 b=PylNbOvhoAnSR/2F1aIg+oeJpr6ibYaHhKBqR3Wvnj1tlrtYrp62emq39DFw6YQBmP
 IBkyReHL9Ws+MEfjHbQo/eRngKOP8l5MD9n44L+PxVAscl4GOcDctq/rVsRldXniNL6L
 wPU6OI1JOrlE4JIPKeNSjYB8tHbS8ylkPOHnpQpJb8jWyoR+PAjnPlEERtkCLGpDPLsS
 AjD2VmNCdebdVsLdxlvwWe7Esp1l4TWrUV0sLqE4o+JTWlmDRpbYw+aG5ah+9hNncjoS
 ZEV3kYq6lK/XjROYDwFIbzedkA+L4JoRiDQ3nM7eZurQ//g6bzMjwEDthKvo10srflRt
 kYkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795935284; x=1796540084;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HhO6X+/Ft6AR07YTkusZUQmRTEjCW4T3i7Ss+KyfYsg=;
 b=eXj87V35YBhPr0Lael8sppV7Nar/bsu3stdg7trrA0te1GPfcgbVT01wWMVqwF90dk
 +LJQsAlC8EPdPqp1RJEGEPxbYNXYlAcvx74q1kqQhOPq4MsLs/xnp8lLSDRZeOswUZ1S
 1uQA3WYCsnllXgdoRFBjD5XpEoMTzKqXzoUMVt3XJcel0L9ZnqjSVhGXj5I1h87apWVM
 HZ67KaL+q7OmTVrMaW1DeWfEAo8WRc3c1GCOQzStosbpERrz56PWy8vyTy63yAHCVnbR
 JKt7wx9IxI4qWlgOubw8jQy5KUsbtOTmmNaeOD8AGJlpuPoD0f/arR4d7iZnkgakQEhG
 41FQ==
X-Gm-Message-State: APuU4Z//dInsDLm3kLtgmR54CjygkO5W78R+md56I8Tb6cwKPDODqxqG
 IDcIMqQVhK567wmG+jNeQDp5RezoNIJFhocs2pn5ei5Y3I8oaGfk0wWc
X-Gm-Gg: AZFdTZfoMYIQ5KkP/DnAvhbNrElYzyJXntPEglIUJbaWFEn/7jiwclhB/od/9ahBQDz
 e2YYMaZlnfrTd7KXLdG0ls5ZgNiH6QKqPr6YK+S3d0/GXnyBTI/oXZcO+sk/GkkxgTbqhL30+RY
 q7mCdiudd6R48tWZX7qP6OEPKQgSV/o3dM3T0zysZ/FaHBCuN21Bg1cqKwed+a377QQsaepaX8y
 5o2glT8watKNNs3mMEvGRbKXMnMf9JYNewjLgd9YdLdC70usvWzP/CxpYFitCFlrg04qjA6/muR
 N5xbLPJHMTyVeT8bDnHTcE98jq8CerfKbLp27TxbXPSJUc/SdnCM6g/IFvsOxUJFz5Q/2Op9p1G
 prhoGOKAqKT+l3zAGxH+fpM8LT2hh9wqLAhyxEeCrrtI7G9SZZ0nvEHt/M8R6IKzI0vQ8rEYXaF
 eWdi3wC1D4RcgOV9FZkxqwwOHJD8tpprrOWDHz+xNkEo5P/ULfKBwH13GRtZKolWjCzbybBUWlW
 +spYTvuYfngmxkKw53bXNAqKdO3z59pdJRpvNeSeECnHD+BxZTzSdQo2y1chRs3KjMUBQbPSm4+
 7HI1rYtIGRaWkXKjU2FSy0ZivofQtWPLVE8lWWPRZfENuhRLucdvH75HCgexGRB12WtgF1SLRwg
 2ZADsqyfKgmbxnGberIrYl1hrrjmLuIzWdJmddyynXm0F2FoKMezU1+mRh4OL1f79m1wJzQsSDX
 yaIbzNpf6fLYm7dQCEVY5G7RIo6T05CtKhuSxFVhxXHWlEva3QyZMLrOGmCn/GZW8Xhh1ZvjIs2
 oC5Tg==
X-Received: by 2002:a05:6808:3008:b0:573:8f51:6f1 with SMTP id
 5614622812f47-57a0b04149dmr20154767b6e.23.1795935284429; 
 Sat, 28 Nov 2026 22:54:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57a3485a164sm21001063b6e.10.2026.11.28.22.54.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 22:54:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 28 Nov 2026 23:54:33 -0700
Subject: [PATCH v2 02/11] net: fastboot: pass complete UDP packets to transport
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-submit-lwip-fastboot-v1-v2-2-2cac7858b38f@gmail.com>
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

The UDP protocol engine currently builds packets in the legacy stack's TX
buffer. Move packet construction into the shared engine and pass complete
packets to a transport output hook so the engine can also run over lwIP.

Keep legacy transport behavior unchanged while making packet output
independent of the network stack's buffer.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 include/net/fastboot_udp.h | 24 +++++++++++++++++++++---
 net/fastboot-udp-common.c  | 17 +++++------------
 net/fastboot_udp.c         | 12 ++++--------
 3 files changed, 30 insertions(+), 23 deletions(-)

diff --git a/include/net/fastboot_udp.h b/include/net/fastboot_udp.h
index b50863964f5..d08ad6cdc81 100644
--- a/include/net/fastboot_udp.h
+++ b/include/net/fastboot_udp.h
@@ -6,16 +6,34 @@
 #ifndef __NET_FASTBOOT_H__
 #define __NET_FASTBOOT_H__
 
+#include <stdbool.h>
+#include <linux/types.h>
+
 /**
  * Wait for incoming UDP fastboot comands.
  */
 void fastboot_udp_start_server(void);
 
-/* Transport hooks used by the common UDP protocol engine. */
-uchar *fastboot_udp_tx_buffer(void);
-void fastboot_udp_output(unsigned int len);
+/**
+ * fastboot_udp_output() - Send a complete Fastboot UDP packet
+ *
+ * @packet: Packet bytes, including the UDP Fastboot header
+ * @len: Packet length
+ * Return: true if the packet was accepted by the transport
+ */
+bool fastboot_udp_output(const u8 *packet, unsigned int len);
 
+/**
+ * fastboot_udp_input() - Process a received Fastboot UDP packet
+ *
+ * @packet: Packet bytes, including the UDP Fastboot header
+ * @len: Packet length
+ */
 void fastboot_udp_input(uchar *packet, unsigned int len);
+
+/**
+ * fastboot_udp_init() - Initialize Fastboot UDP protocol state
+ */
 void fastboot_udp_init(void);
 
 #endif /* __NET_FASTBOOT_H__ */
diff --git a/net/fastboot-udp-common.c b/net/fastboot-udp-common.c
index 95f2fa310dd..ce26ece494c 100644
--- a/net/fastboot-udp-common.c
+++ b/net/fastboot-udp-common.c
@@ -51,7 +51,7 @@ static void fastboot_udp_send_response(const char *response)
 		.seq = htons(sequence_number)
 	};
 	++sequence_number;
-	packet = fastboot_udp_tx_buffer();
+	packet = last_packet;
 	packet_base = packet;
 
 	/* Write headers */
@@ -63,11 +63,8 @@ static void fastboot_udp_send_response(const char *response)
 
 	len = packet - packet_base;
 
-	/* Save packet for retransmitting */
 	last_packet_len = len;
-	memcpy(last_packet, packet_base, last_packet_len);
-
-	fastboot_udp_output(len);
+	fastboot_udp_output(packet_base, len);
 }
 
 /**
@@ -121,13 +118,12 @@ static void fastboot_send(struct fastboot_header header, char *fastboot_data,
 	 * We will always be sending some sort of packet, so
 	 * cobble together the packet headers now.
 	 */
-	packet = fastboot_udp_tx_buffer();
+	packet = last_packet;
 	packet_base = packet;
 
 	/* Resend last packet */
 	if (retransmit) {
-		memcpy(packet, last_packet, last_packet_len);
-		fastboot_udp_output(last_packet_len);
+		fastboot_udp_output(last_packet, last_packet_len);
 		return;
 	}
 
@@ -208,11 +204,8 @@ static void fastboot_send(struct fastboot_header header, char *fastboot_data,
 
 	len = packet - packet_base;
 
-	/* Save packet for retransmitting */
 	last_packet_len = len;
-	memcpy(last_packet, packet_base, last_packet_len);
-
-	fastboot_udp_output(len);
+	fastboot_udp_output(packet_base, len);
 
 	fastboot_handle_boot(cmd, strncmp("OKAY", response, 4) == 0);
 
diff --git a/net/fastboot_udp.c b/net/fastboot_udp.c
index 606ace1e89f..ef96c4dd6e9 100644
--- a/net/fastboot_udp.c
+++ b/net/fastboot_udp.c
@@ -10,15 +10,11 @@ static struct in_addr fastboot_remote_ip;
 static int fastboot_remote_port;
 static int fastboot_our_port;
 
-uchar *fastboot_udp_tx_buffer(void)
+bool fastboot_udp_output(const u8 *packet, unsigned int len)
 {
-	return net_tx_packet + net_eth_hdr_size() + IP_UDP_HDR_SIZE;
-}
-
-void fastboot_udp_output(unsigned int len)
-{
-	net_send_udp_packet(net_server_ethaddr, fastboot_remote_ip,
-			    fastboot_remote_port, fastboot_our_port, len);
+	memcpy(net_tx_packet + net_eth_hdr_size() + IP_UDP_HDR_SIZE, packet, len);
+	return net_send_udp_packet(net_server_ethaddr, fastboot_remote_ip,
+				   fastboot_remote_port, fastboot_our_port, len) >= 0;
 }
 
 static void fastboot_handler(uchar *packet, unsigned int dport,

-- 
2.53.0

