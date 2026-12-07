Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA30606A335
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 18:14:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nPQoZUJw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mtz3jK0O
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BA302407EC;
	Mon,  7 Dec 2026 18:14:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YGx-RCU3AMZe; Mon,  7 Dec 2026 18:14:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E50B1407A0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796667287;
	b=Pv6xkRkOxTsQ7sQWbzQFVNI6OrJujebqOVBg2iIbQ4nLloh0SdZbMVoN4l8mJirA+q0R
	 j9+2ghS2ILA6TqVwOSSnd4F/cxL6v/h4tT7L0QBkkfub9x1dEUeo1LAy4ylYwn5sa+9/Z
	 JJdeWwU75+8S+IRIbNciDwziH96EiiJS6PMl8HR311MMH9jK7OA5SPZ4y6tS0qZ66540G
	 TZIW2fcJzhDsl68ct4nio5+5Z+R+kUhdKJbNf+0rkeYy6YQ1VDn2P5+0c1pO+Rf7rJpKn
	 a7AnRDKvdGxsnvjt7kJk9I8z9uD1KSUlgJOOADMjs/vP6DdQQE9fNLZtCkJnUrUo5VA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796667287;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=q8S0+s9gmWYTWkmu+wjD7vt1Sp5wvBNIVqZRb/zKlJA=;
	b=bvmwFmDinGnXMHNl9PVocPN86/AKxayjo97hAy9iDKWe4/V0FdaViTasU5NPedCLzVvv
	 JQcR7HGuSGxB14ZT1g8OJ4CPZcFPPaAVNjtUM4o2afi/JH4hcfYX3a/rjFIkb+UYXHHf2
	 n1EUcaq0LLHA8ag4THqlzKfLY8XHo0iMVuOdjXhO4bdh59EQcpeNJzPM/xW7zFtZZFqDX
	 bxwHxJVRkj4wUT+xjKAsmJbTt4YzJc0akizihxXxm3zmAvS/RQN5PlJl7uThsUaZ/HH0Q
	 G6YDy7mSRZlFFpXomcQRlFmLT3WTL2dEQ2ry0fvoqorrKy5Y/BXwgW2uFB6XAvhgdQA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796667287;
	bh=q8S0+s9gmWYTWkmu+wjD7vt1Sp5wvBNIVqZRb/zKlJA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nPQoZUJwY/DVwKN3BGyUBbYYo9Ko6RYdw3tPOpx6Nljc6TbLhezHiTf4i0meu11eN
	 fwv7w5G6NaFXHLTKbjb8Y0tszVerLf198iKBuswnxcUu0Ire2uxVidYntrAZlgB0vl
	 25qkBkt2GrzdgCQRv3eerirUCKdNwrcPfnfx20zNeZuQlh8yp5LpL3l/xWRUmjwqrX
	 F/CFvS3kGpqkJT+N+5S5TH7UNOZTF0S2nwCr1pESOdPusKYOdO3qaKZBqVxU4t6jME
	 1bpo381IcVnwtjqadgeWMlAOBJR9Uv0vTRHx7T89RR7tseHavBiEC0O71tG6wgbaie
	 RP+sxc4KO6OiA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E50B1407A0;
	Mon,  7 Dec 2026 18:14:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 93C3BD36
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:14:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DE7A880D9F
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:14:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9o70XmNtdX6j for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 18:14:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1A6C680D99
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::331; helo=mail-ot1-x331.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Mtz3jK0O
Received: from mail-ot1-x331.google.com (mail-ot1-x331.google.com
 [IPv6:2607:f8b0:4864:20::331])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1A6C680D99
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:14:41 +0000 (UTC)
Received: by mail-ot1-x331.google.com with SMTP id
 46e09a7af769-8631e07b756so2040625a34.3
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 10:14:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796667280; x=1797272080;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=q8S0+s9gmWYTWkmu+wjD7vt1Sp5wvBNIVqZRb/zKlJA=;
 b=Mtz3jK0OdOoxAtigt/k6FIwc2FC7eDc8RYY4Fe0XrRmMYaE7gcbPj5ujaokvzGlzB3
 93VXNCfoB0k8ENyhyTgXNw1c3Vvq3jE2RBCGo8uysbXLywMN0AbOc95lIqVeZEQkkcAb
 lIq1m3fR5yBchDriRdv8G8fXyyXZQHidyUFCom96SsJPvqnDj9f3g50Namqw+6sBuan5
 O4a64NQLkYnUR7cT8M4nN7BVcg8J4ZXO4XVD9Ym8ExNNsdIrLRxaD2bMJ5DCV8cE/xo7
 oNbkqGCdfh9qFanr6+rWaDJoGRPy9n5IN1mtHapFOdx6zIy461d2sMZoQd5Y3S1+ing/
 HSxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796667280; x=1797272080;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=q8S0+s9gmWYTWkmu+wjD7vt1Sp5wvBNIVqZRb/zKlJA=;
 b=uf2WCukg1T3q02/LV69rGkweAFPgDQmiYGENkocIn68mEIcEK5NYITXcwrW9CDcbxc
 PKlTmZyfUGvzZYdN8HMzVkAdgPzx/+RQ5p6pEAbTVOeuDL+Aqy9G9pRb9EXNw6qn7etg
 /ozE5LPtGolUwJG//uliZZkq22uh5qAkY1Muwn05cPP5f0+oVrFDPP2yeqImiaz3Scn9
 SDAFalsTm7FwpTZ8MBa2tiXuCkStiH3lO+82UScTwpPiLxqlcQ6hKK/OXDbtmC2aQxVm
 EI6XWGwUWHwsiUiYskpDwinoEA9MVYR3/TufsQwdoCISgrogw6DXIyy1wKu0SUBHebsM
 hLrg==
X-Gm-Message-State: APuU4Z+q5lIn3eDwj69jfXWEx78qTfbV07qjOeJb+jebNq8LE2XM63g4
 rpIzBkexH+BphMESrfBQCA7oUi5IOpjn+PLKQNbvYy/MWB6s8TZYJ81n1faXVw0S
X-Gm-Gg: AZFdTZdVDUf8AgbdLwc4FYxPR/uAyrHFnqWwi49hYz14Ei+TVKD5EWLl26rfYVHWvPq
 wNmk/+lDTCgobyrI/Yc9R6QOCKKBtf/zRE90uCYEWKiDxbxUYKd/q6t2N10ln04LEMF0R7E5r0Y
 uQbqr7lwvlN7o1rcLgokqgxWdwKjOae/xgLDQY7vHqiHFmUvHzp20hhsMDPBrLgZD3UvKw/Ui1u
 +Y5q2ibEDsjCud8TeS8vjQBkEqHHwWVgQ7JFcl4iDpGNIi4jt8CU132ndgow2KqKpXC63grahfK
 FukBHFDyDqvIFSYXRdKkzGpL2EBG3vf8Etwr34iVKsHE6d/sHlg0LCfMgonxErKBlOO0OGgbfAO
 plgPTjy7Ja/DfJOjukmPzJ0BVaNtLpoLju6bZaAYHdzzIrFgsiSyPHXCwKc+OHBknvZ7VbUmtXo
 NFHPV9wodfUk3pVyF3Utr31Kzkv/N1WPTQXjMnSoWC/S2vOJ2TpLd/5SfPW8JKLHxVc+psS6k4i
 u7hw/ehEkOc5MZPKkRjElNFdeIJ6IWivkZ5uvaqOQQWPLb/XNPGRJhRcbKOo7ZV9dRwXNsQRSwb
 coxYJjlMMXd+R+kIuX8zrXJeuT5Lm9vmKJS3DF4gD/sEeFXUHcBa5dJegbwbCPOZ9ZmMMz9jodh
 xDjlT9nQ+4rGggaI0J/LD8Urmo888xmIuLD3dARV5T7ATjE9AhtNUFeUwwVnVU3+5XibmDWUc9l
 jMgS+H2QZFM/9ORvoynzNp06JBSKaaReIdWdf1SF+jd9Cu4Rt8SgJHix4=
X-Received: by 2002:a05:6830:6759:b0:864:9d4:8397 with SMTP id
 46e09a7af769-86409d48736mr5213857a34.7.1796667280294; 
 Mon, 07 Dec 2026 10:14:40 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f815f267sm11798774a34.2.2026.12.07.10.14.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 10:14:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 11:14:08 -0700
Subject: [PATCH v4 02/11] net: fastboot: pass complete UDP packets to transport
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-submit-lwip-fastboot-v1-v4-2-32df5fe57584@gmail.com>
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

The UDP protocol engine currently builds packets in the legacy stack's TX
buffer. Move packet construction into the shared engine and pass complete
packets to a transport output hook so the engine can also run over lwIP.

Keep legacy transport behavior unchanged while making packet output
independent of the network stack's buffer.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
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

