Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79DAA606A320
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 21:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=a+qEPGSJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lfAKOHNy
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 545E781EA1;
	Tue,  1 Dec 2026 21:33:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wBNzcAG_Z4El; Tue,  1 Dec 2026 21:33:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2451C81EA5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796160806;
	b=JDWkpwgNhBFlXV5Aw8LBo8TmHPPL7wONRj3cAyqjHLTOG773P3JgSSLhAveLmnsWBfZV
	 +eC7BIdLUp/ZE2uj8C83Bose68AOHQEtm3cbsQx3Nb6CHJwKgWCpWArLoiG3TvE55HwV7
	 CwRFQUUjhh5McFdYhtDj8ftNwpFBMk2uMdGuIcM5aDxmd44L9J/YBCaswfBVrB3YpHW/9
	 x2vi1ZQZK6k2w+J2XQ/kSYoX64QsjtjufO5+OQSjT07M2KbOcDaJnukmtqUO2uEXNEeZz
	 skdRw/VM3OoyYNTDg0vvsX+mHlJ+joC8VfkL7cXAOcBvQ/nXlMzUo92I+OaYBXrG5pw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796160806;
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
	b=asRdqCl9rj6pylOExRClQivJ5sTkozN+PVh8UtDGX7A13tdJ/3BdWIK+E/UOMScc8/qh
	 S6EDX8Xg3hFfvXvsrrkc87Rd9uRBlChoh80xwIEeOZ630XkMWWTVqsRc58nEkGF6u3QlF
	 eBApVqNqaDgKvrXWyYMgxnCSkjHGItR8FrE/j6oBP2ktide4p2FBpXErQsmDxwCbhF486
	 kp75mb+tKW7RVab4wjF8I/vjnFIGwJ07y8bEvapwVbxS2qzHYJCFmxQ9nGYpibMLO6/jm
	 Mgig7YP7eUv9EF7NSWyYnjgf5h9VfF08C2C5IB5UzPDKVmTyRLYuiG9J8yBtmjX+3aw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796160806;
	bh=HhO6X+/Ft6AR07YTkusZUQmRTEjCW4T3i7Ss+KyfYsg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=a+qEPGSJ+WuE7ayuOH6V8EZttIGl7IpaP6uE7AG1uuZk+CwHSr1tx/HlXYm1zZo/7
	 E9KVbihBOIJ1kvia2RYj6q5kdTHybHVsDyGZoMMrKyU1t/xvaqHz72h9/DBH5lXCd/
	 frXIpmKwBNruSy36AP2elTiYzmNBqfm9HbGwb12DSyxWyvEM+s+c81tuWyuuden6qe
	 8taj++5EgcTyr7QXYue5PHwEQ3k+wSfSVEwW0iUNbjpQnGyhb5OGfBe4Kojr715gtH
	 7MnF8A30Ft8RN3pT8yQSCa7rCLeI+y9hToEJAlnCFpRjnSBouYlWmCYJNtnDmvTF3I
	 Vof/WrnFWmTwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2451C81EA5;
	Tue,  1 Dec 2026 21:33:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 17F4B472
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F24374038B
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id udtKqn7wZt5s for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 21:33:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 317A14008A
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c31; helo=mail-oo1-xc31.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=lfAKOHNy
Received: from mail-oo1-xc31.google.com (mail-oo1-xc31.google.com
 [IPv6:2607:f8b0:4864:20::c31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 317A14008A
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:21 +0000 (UTC)
Received: by mail-oo1-xc31.google.com with SMTP id
 006d021491bc7-71b45386310so6001436eaf.3
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 13:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796160800; x=1796765600;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HhO6X+/Ft6AR07YTkusZUQmRTEjCW4T3i7Ss+KyfYsg=;
 b=lfAKOHNy8byR2jIvH3ImopjczlIHNoho/fv2LwnPZ3WuhptiuORv/WBajx0pHrir+d
 CdVbuE53Qf0BhdNrHqekQk5GefucLHcOz6axh3bvn5LV72EDzfu8vKFl4GB8jvYPLOPI
 86XuPFlFqRZ39z5qFjAM7fGdDYwIBYkRGwJo8ZNuH3PjoIgHFhdJkgDQJTQLEqeM1AQi
 LN+8df316poIEqNDZTbUSgNEgf2SoR3WLg+A+JmAvzqcEvkZF98aAY/ai7XpxYTMO9QH
 wrjgql4t6D5lZR3S8ctl8gsp9Op0FJjiOw1RrgLe1B1Vlly3hIptO+HfAGsSHwqLZMd+
 +jwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796160800; x=1796765600;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HhO6X+/Ft6AR07YTkusZUQmRTEjCW4T3i7Ss+KyfYsg=;
 b=M0S6vUNSMWJzAFO69AbjJvx6PJOBvF5Ia0EXxQNdyPkSbrKfhWyY4NScpJm9mb+FaE
 jJAxd7n6oGzdncMpa0u3S5BQHtHnU6oAX6iWjc8p+wRkltFWQ+wc7oCIfRzAQizVRRj3
 lSa8cdlanyjAOHAeDJOigmt/O663OFhJc6RpVrDLKyidD6yu9c2GyBPRnxQuZ0RwjR4q
 bbIvcuXhCBuwpUNwgPkXZCx4e6Aav2O9v+UTnlB9CYN7EfMSjn3H+MAz7DjI6TTlqLEF
 wNoriwIt7mVq0WBLimECvmlixPSfMF85kDycw+7S1Bcix7/BQJjZQ+mvf5AiT9Gy8I/T
 RVaQ==
X-Gm-Message-State: APuU4Z912cFcJ0J103Pm7C4/SKIJnU4izN+nySV070vmv2SA6mByMSPJ
 sP9P+bp3/9s4kJJXonuY//1iYc3PYvXusJ7DgUzM4vTE91dAGtLOO4MQ
X-Gm-Gg: AZFdTZcr89k5+rNHqImmrNtDyjgIONaEW8Jk+nUabhVW/wYR8eX2jCVX9mrymKCMCKv
 Ctk9Tu6hWkMZLSJzpPxI4H6v0Zz6DwhKp730n+EIEuwz6wVoWVc0i+KrB2naPEs49NDXIh3XdQn
 f35bD6bj8dIpTjrtSHt6vUIu54D+kkd2Jgn0rY9m/Dt3daJLQelKCxDatLiGcps2W2N223hoNdD
 sRfB32rEjZqWoxvTb4/3HI3lWtgbPUMtKwbcBLtAMo0JLdiM3xzcQGHXjbXXhHC9n+V4dU0duiM
 YlN7iAeCEtLVMYdmMZ2dvU58Jg71cxpz8AirhEfTpDl7ExoSlKjrEN8/7WmK5cjbdzsXzr6sZNE
 VHOGrYf4MgnKEr9gN6dHQWPUDVS2C6CqhJ3uN2+kjmKksgPOywyezZQnD/32thEhHH3BO2EgEGU
 FbisIfQFTr25HRWe2QHSR98hjM0sNMb53nkI3xrppcd+4/+yC58i9J4sylCJPiyLeWxfdZ3lL7K
 /9c/5d19/invt5HsW77uf/W/ZxAb0987yPAkcO4XWPlaBjunezA49rTo0Xw8vHpp3pTqShpyRsL
 2eGfk68Y1NXa+U2CU1UIXFkhT2cFqGpJlDNU11coQTm/BCiZt7sB440LlOsFl5dI3RmXI2jSS9r
 G0COgcPzLnBP+RjKW8fZZbjwZ4ukUudGv1gxfiW/ug79MK+OIc+cDvF2u0TiM6FvLU/PCiOjNI1
 7FUsuxvFWIpYUrtzTCJwfrDq/4VOjvkFK9cuxxykZ+nGQyxYk1fJ/dLJIxfUOrp6LHpbb/MBoD5
 vo=
X-Received: by 2002:a05:6820:1518:b0:71b:79a2:59d8 with SMTP id
 006d021491bc7-71b79a2944amr20678717eaf.77.1796160800486; 
 Tue, 01 Dec 2026 13:33:20 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8639242b7eesm11415237a34.24.2026.12.01.13.33.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 13:33:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 01 Dec 2026 14:32:43 -0700
Subject: [PATCH v3 02/11] net: fastboot: pass complete UDP packets to transport
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-submit-lwip-fastboot-v1-v3-2-bcde28f6d2f2@gmail.com>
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

